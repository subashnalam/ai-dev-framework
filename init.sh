#!/bin/bash

# ai-dev-framework initialization script
# This script scaffolds the .ai/ directory structure in any project
#
# Usage:
#   bash init.sh                    # Scaffolds .ai/ in current directory
#   bash init.sh /path/to/project   # Scaffolds .ai/ in specified directory
#
# On Windows use init.ps1 instead:
#   powershell -ExecutionPolicy Bypass -File .\init.ps1

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Get the directory where this script is located (framework directory)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATES_DIR="$SCRIPT_DIR/templates"
BOOTSTRAP_DIR="$SCRIPT_DIR/bootstrap"

# Target directory (where to create .ai/)
TARGET_DIR="${1:-.}"  # Use provided directory or current directory
AI_DIR="$TARGET_DIR/.ai"

# Functions
print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

print_info() {
    echo -e "${YELLOW}ℹ${NC} $1"
}

# Check if .ai/ already exists
if [ -d "$AI_DIR" ]; then
    print_error ".ai/ directory already exists in $TARGET_DIR"
    echo ""
    read -p "Do you want to overwrite it? (yes/no): " -r
    if [[ ! $REPLY =~ ^[Yy][Ee][Ss]$ ]]; then
        print_info "Aborted. No changes made."
        exit 0
    fi
    print_info "Removing existing .ai/ directory..."
    rm -rf "$AI_DIR"
fi

# Create directory structure
print_info "Creating .ai/ directory structure..."

mkdir -p "$AI_DIR"
mkdir -p "$AI_DIR/decisions"
mkdir -p "$AI_DIR/components"
mkdir -p "$AI_DIR/archives"

print_success "Directory structure created"

# Copy template files
print_info "Copying template files..."

# Core memory files
cp "$TEMPLATES_DIR/PROJECT.md" "$AI_DIR/PROJECT.md"
cp "$TEMPLATES_DIR/SESSION.md" "$AI_DIR/SESSION.md"
cp "$TEMPLATES_DIR/COORDINATOR.md" "$AI_DIR/COORDINATOR.md"
cp "$TEMPLATES_DIR/SESSION-LOG.md" "$AI_DIR/SESSION-LOG.md"
cp "$TEMPLATES_DIR/WORKSPACE.md" "$AI_DIR/WORKSPACE.md"
cp "$TEMPLATES_DIR/engineering-memory.md" "$AI_DIR/engineering-memory.md"
cp "$TEMPLATES_DIR/rework-prevention.md" "$AI_DIR/rework-prevention.md"

print_success "Core files copied"

# Decision files
cp "$TEMPLATES_DIR/decisions/architecture.md" "$AI_DIR/decisions/architecture.md"
cp "$TEMPLATES_DIR/decisions/design-patterns.md" "$AI_DIR/decisions/design-patterns.md"
cp "$TEMPLATES_DIR/decisions/security.md" "$AI_DIR/decisions/security.md"
cp "$TEMPLATES_DIR/decisions/performance.md" "$AI_DIR/decisions/performance.md"
cp "$TEMPLATES_DIR/decisions/third-party.md" "$AI_DIR/decisions/third-party.md"
cp "$TEMPLATES_DIR/decisions/rejected-ideas.md" "$AI_DIR/decisions/rejected-ideas.md"

print_success "Decision files copied"

# Component template (as reference, not used directly)
cp "$TEMPLATES_DIR/components/_TEMPLATE.md" "$AI_DIR/components/_TEMPLATE.md"

print_success "Component template copied"

# Update PROJECT.md with initial state
print_info "Initializing PROJECT.md..."

# Set bootstrap status to IN_PROGRESS (agent will complete it)
TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
sed -i "s/bootstrap_status: COMPLETE/bootstrap_status: IN_PROGRESS/" "$AI_DIR/PROJECT.md" 2>/dev/null || \
    sed -i '' "s/bootstrap_status: COMPLETE/bootstrap_status: IN_PROGRESS/" "$AI_DIR/PROJECT.md" # macOS compatibility
sed -i "s/Last Updated\]: \[YYYY-MM-DD HH:MM\]/Last Updated]: $TIMESTAMP/" "$AI_DIR/PROJECT.md" 2>/dev/null || \
    sed -i '' "s/Last Updated\]: \[YYYY-MM-DD HH:MM\]/Last Updated]: $TIMESTAMP/" "$AI_DIR/PROJECT.md" # macOS compatibility

print_success "PROJECT.md initialized (bootstrap status: IN_PROGRESS)"

# Create initial SESSION-LOG.md entry
print_info "Creating initial session log entry..."

cat > "$AI_DIR/SESSION-LOG.md" << EOF
# Session Log

**Purpose**: Chronological record of all development sessions.

---

## Session: $TIMESTAMP
**Agent**: init.sh script  
**Objective**: Initialize ai-dev-framework  
**Outcome**: \`PARTIAL\`

### Summary
Created .ai/ directory structure with all template files. Bootstrap status set to IN_PROGRESS. AI agent should complete bootstrap process by scanning project and filling in PROJECT.md details.

### Changes Made
- Created .ai/ directory structure
- Copied all template files
- Initialized PROJECT.md with placeholder values

### Next Session Should
**Start with**: AI agent should run bootstrap protocol (see bootstrap/BOOTSTRAP.md) to complete initialization.

**Priority**: HIGH — Framework is not usable until bootstrap completes.

---
EOF

print_success "Initial session log entry created"

# Summary
echo ""
echo "================================================"
print_success "ai-dev-framework initialized successfully!"
echo "================================================"
echo ""
echo "Created in: $AI_DIR"
echo ""
echo "Files created:"
echo "  - PROJECT.md (needs completion)"
echo "  - SESSION.md"
echo "  - COORDINATOR.md"
echo "  - SESSION-LOG.md"
echo "  - WORKSPACE.md"
echo "  - engineering-memory.md"
echo "  - rework-prevention.md"
echo "  - decisions/ (6 files)"
echo "  - components/"
echo ""
print_info "Next steps:"
echo "  1. Have an AI agent read .ai/PROJECT.md"
echo "  2. Agent should follow bootstrap protocol in bootstrap/BOOTSTRAP.md"
echo "  3. Agent will scan project and complete PROJECT.md"
echo "  4. Once bootstrap complete, framework is ready for use"
echo ""
print_info "For AI agents:"
echo "  Read AGENTS.md in the framework directory for load sequence"
echo ""
