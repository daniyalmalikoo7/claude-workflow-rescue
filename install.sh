#!/usr/bin/env bash
set -euo pipefail

RESCUE_VERSION="2.0.0"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR=".claude/_pre-rescue-backup"

usage() {
  echo "Usage: bash install.sh <target-project-path>"
  echo ""
  echo "Installs the rescue workflow (v${RESCUE_VERSION}) into an existing project."
  echo "Backs up any existing .claude/ and CLAUDE.md before installing."
  echo ""
  echo "Options:"
  echo "  -h, --help    Show this help message"
  echo "  --dry-run     Show what would be installed without changing anything"
  exit 0
}

DRY_RUN=false
TARGET=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    -h|--help) usage ;;
    --dry-run) DRY_RUN=true; shift ;;
    *) TARGET="$1"; shift ;;
  esac
done

if [[ -z "$TARGET" ]]; then
  echo "Error: No target project path provided."
  usage
fi

TARGET="$(cd "$TARGET" 2>/dev/null && pwd)" || {
  echo "Error: Target path '$1' does not exist."
  exit 1
}

if [[ "$TARGET" == "$SCRIPT_DIR" ]]; then
  echo "Error: Cannot install rescue into the rescue workflow repo itself."
  exit 1
fi

has_project_file() {
  [[ -f "$TARGET/package.json" ]] || \
  [[ -f "$TARGET/requirements.txt" ]] || \
  [[ -f "$TARGET/pyproject.toml" ]] || \
  [[ -f "$TARGET/Cargo.toml" ]] || \
  [[ -f "$TARGET/go.mod" ]] || \
  [[ -f "$TARGET/pom.xml" ]] || \
  [[ -f "$TARGET/Gemfile" ]]
}

if ! has_project_file; then
  echo "Warning: No recognized project file (package.json, requirements.txt, etc.) found in $TARGET"
  echo "Are you sure this is a project directory? (y/N)"
  read -r confirm
  [[ "$confirm" =~ ^[Yy]$ ]] || exit 1
fi

log() { echo "  $1"; }
log_section() { echo ""; echo "[$1]"; }

if $DRY_RUN; then
  echo "=== DRY RUN — No changes will be made ==="
  echo ""
fi

echo "Installing rescue workflow v${RESCUE_VERSION} into:"
echo "  $TARGET"

# --- Step 1: Backup existing state ---
log_section "Backup"

backup_file() {
  local src="$1"
  local rel="${src#$TARGET/}"
  local dest="$TARGET/$BACKUP_DIR/$rel"
  if $DRY_RUN; then
    log "Would back up: $rel"
    return
  fi
  mkdir -p "$(dirname "$dest")"
  cp -a "$src" "$dest"
  log "Backed up: $rel"
}

if [[ -d "$TARGET/.claude" ]]; then
  if [[ -d "$TARGET/$BACKUP_DIR" ]]; then
    echo "Error: Backup directory already exists ($BACKUP_DIR)."
    echo "A previous rescue installation was not uninstalled."
    echo "Run: bash $TARGET/$BACKUP_DIR/uninstall.sh"
    exit 1
  fi
  $DRY_RUN || mkdir -p "$TARGET/$BACKUP_DIR"
  for item in "$TARGET/.claude"/*; do
    [[ "$(basename "$item")" == "_pre-rescue-backup" ]] && continue
    backup_file "$item"
  done
fi

[[ -f "$TARGET/CLAUDE.md" ]] && backup_file "$TARGET/CLAUDE.md"
[[ -f "$TARGET/settings.json" ]] && backup_file "$TARGET/settings.json"
[[ -f "$TARGET/.claudeignore" ]] && backup_file "$TARGET/.claudeignore"
[[ -f "$TARGET/.cursor/rules/rescue.mdc" ]] && backup_file "$TARGET/.cursor/rules/rescue.mdc"

if [[ ! -d "$TARGET/.claude" ]] && [[ ! -f "$TARGET/CLAUDE.md" ]]; then
  log "No existing .claude/ or CLAUDE.md found — clean install"
fi

# --- Step 2: Install rescue files ---
log_section "Install"

copy_dir() {
  local src="$1"
  local dest="$TARGET/$2"
  if $DRY_RUN; then
    local count
    count=$(find "$src" -type f | wc -l | tr -d ' ')
    log "Would install: $2 ($count files)"
    return
  fi
  mkdir -p "$dest"
  cp -a "$src"/. "$dest"/
  log "Installed: $2"
}

copy_file() {
  local src="$1"
  local dest="$TARGET/$2"
  if $DRY_RUN; then
    log "Would install: $2"
    return
  fi
  mkdir -p "$(dirname "$dest")"
  cp -a "$src" "$dest"
  log "Installed: $2"
}

copy_dir "$SCRIPT_DIR/.claude/agents" ".claude/agents"
copy_dir "$SCRIPT_DIR/.claude/commands" ".claude/commands"
copy_dir "$SCRIPT_DIR/.claude/hooks" ".claude/hooks"
copy_dir "$SCRIPT_DIR/.claude/skills" ".claude/skills"
copy_dir "$SCRIPT_DIR/.claude/schemas" ".claude/schemas"
copy_dir "$SCRIPT_DIR/.claude/state" ".claude/state"
copy_dir "$SCRIPT_DIR/.claude/memory" ".claude/memory"
copy_file "$SCRIPT_DIR/CLAUDE.md" "CLAUDE.md"

# --- Step 3: Merge settings.json ---
log_section "Merge"

if ! $DRY_RUN; then
  if [[ -f "$TARGET/settings.json" ]]; then
    log "Merging settings.json (preserving existing permissions)"
    python3 -c "
import json, sys
existing = json.load(open('$TARGET/settings.json'))
rescue = json.load(open('$SCRIPT_DIR/settings.json'))
ea = set(existing.get('permissions',{}).get('allow',[]))
ra = set(rescue.get('permissions',{}).get('allow',[]))
ed = set(existing.get('permissions',{}).get('deny',[]))
rd = set(rescue.get('permissions',{}).get('deny',[]))
merged = existing.copy()
merged.setdefault('permissions',{})
merged['permissions']['allow'] = sorted(ea | ra)
merged['permissions']['deny'] = sorted(ed | rd)
if 'defaultMode' in rescue.get('permissions',{}):
    merged['permissions'].setdefault('defaultMode', rescue['permissions']['defaultMode'])
json.dump(merged, open('$TARGET/settings.json','w'), indent=2)
print('  done')
" 2>/dev/null || {
      log "Python merge failed — copying rescue settings.json as-is"
      cp "$SCRIPT_DIR/settings.json" "$TARGET/settings.json"
    }
  else
    cp "$SCRIPT_DIR/settings.json" "$TARGET/settings.json"
    log "Installed: settings.json (no existing file to merge)"
  fi

  if [[ -f "$TARGET/.claudeignore" ]]; then
    log "Merging .claudeignore (appending rescue exclusions)"
    rescue_marker="# --- rescue workflow exclusions ---"
    if ! grep -qF "$rescue_marker" "$TARGET/.claudeignore" 2>/dev/null; then
      {
        echo ""
        echo "$rescue_marker"
        cat "$SCRIPT_DIR/.claudeignore"
      } >> "$TARGET/.claudeignore"
    fi
    log "done"
  else
    cp "$SCRIPT_DIR/.claudeignore" "$TARGET/.claudeignore"
    log "Installed: .claudeignore (no existing file to merge)"
  fi
else
  log "Would merge: settings.json"
  log "Would merge: .claudeignore"
fi

# --- Step 4: Cursor IDE support ---
if [[ -d "$SCRIPT_DIR/.cursor/rules" ]]; then
  copy_file "$SCRIPT_DIR/.cursor/rules/rescue.mdc" ".cursor/rules/rescue.mdc"
fi

# --- Step 5: Create runtime directories ---
log_section "Runtime directories"

RUNTIME_DIRS=(
  "docs/audit"
  "docs/triage"
  "docs/fix"
  "docs/reports"
  "docs/ship"
  "docs/memory/sessions"
)

for dir in "${RUNTIME_DIRS[@]}"; do
  if $DRY_RUN; then
    log "Would create: $dir/"
  else
    mkdir -p "$TARGET/$dir"
    log "Created: $dir/"
  fi
done

# --- Step 6: Generate uninstaller ---
log_section "Uninstaller"

if ! $DRY_RUN; then
  cat > "$TARGET/$BACKUP_DIR/uninstall.sh" << 'UNINSTALL_EOF'
#!/usr/bin/env bash
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$(dirname "$SCRIPT_DIR")")"

echo "Uninstalling rescue workflow from: $PROJECT_DIR"

RESCUE_DIRS=(
  ".claude/agents" ".claude/commands" ".claude/hooks"
  ".claude/skills" ".claude/schemas" ".claude/state" ".claude/memory"
)
for dir in "${RESCUE_DIRS[@]}"; do
  [[ -d "$PROJECT_DIR/$dir" ]] && rm -rf "$PROJECT_DIR/$dir" && echo "  Removed: $dir"
done

[[ -f "$PROJECT_DIR/.cursor/rules/rescue.mdc" ]] && rm "$PROJECT_DIR/.cursor/rules/rescue.mdc" && echo "  Removed: .cursor/rules/rescue.mdc"

if [[ -f "$SCRIPT_DIR/CLAUDE.md" ]]; then
  cp "$SCRIPT_DIR/CLAUDE.md" "$PROJECT_DIR/CLAUDE.md"
  echo "  Restored: CLAUDE.md"
else
  rm -f "$PROJECT_DIR/CLAUDE.md"
  echo "  Removed: CLAUDE.md (no original to restore)"
fi

if [[ -f "$SCRIPT_DIR/settings.json" ]]; then
  cp "$SCRIPT_DIR/settings.json" "$PROJECT_DIR/settings.json"
  echo "  Restored: settings.json"
fi

if [[ -f "$SCRIPT_DIR/.claudeignore" ]]; then
  cp "$SCRIPT_DIR/.claudeignore" "$PROJECT_DIR/.claudeignore"
  echo "  Restored: .claudeignore"
fi

for item in "$SCRIPT_DIR"/.claude/*; do
  [[ -e "$item" ]] || continue
  dest="$PROJECT_DIR/.claude/$(basename "$item")"
  cp -a "$item" "$dest"
  echo "  Restored: .claude/$(basename "$item")"
done

echo ""
echo "Rescue workflow uninstalled. docs/ directory preserved (contains rescue artifacts)."
echo "You can safely delete $SCRIPT_DIR now."
UNINSTALL_EOF
  chmod +x "$TARGET/$BACKUP_DIR/uninstall.sh"
  log "Generated: $BACKUP_DIR/uninstall.sh"
else
  log "Would generate: $BACKUP_DIR/uninstall.sh"
fi

# --- Summary ---
echo ""
echo "========================================"
echo " Rescue workflow v${RESCUE_VERSION} installed"
echo "========================================"
echo ""
echo "  Target:     $TARGET"
echo "  Agents:     24 (5 phases)"
echo "  Commands:   8 (/audit /triage /fix /validate /ship /status /assess /retro)"
echo "  Hooks:      7"
echo "  Schemas:    7"
if [[ -d "$TARGET/$BACKUP_DIR" ]] || $DRY_RUN; then
  echo "  Backup:     $BACKUP_DIR/"
fi
echo ""
echo "  Next steps:"
echo "    1. Open the project in Claude Code or Cursor"
echo "    2. Run /assess for a quick complexity check"
echo "    3. Run /audit to begin Phase 0 — automated codebase assessment"
echo ""
echo "  Uninstall:"
echo "    bash $BACKUP_DIR/uninstall.sh"
echo ""
