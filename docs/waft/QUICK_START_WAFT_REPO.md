# Quick Start: Setting Up Waft Repository

The Waft framework is ready to be extracted into its own repository at [https://github.com/ctavolazzi/waft.git](https://github.com/ctavolazzi/waft.git).

## Automated Setup (Recommended)

Run the setup script:

```bash
cd /Users/ctavolazzi/Code/active/NovaSystem-Codex
./scripts/setup_waft_repo.sh ../waft
```

This will:
- ✅ Initialize the waft repository
- ✅ Create proper structure
- ✅ Copy all Waft files
- ✅ Set up pyproject.toml
- ✅ Create README, LICENSE, .gitignore

## Manual Setup

If you prefer manual setup or the script doesn't work:

### Step 1: Clone Repository

```bash
cd ~/Code/active
git clone https://github.com/ctavolazzi/waft.git
cd waft
```

### Step 2: Initialize Project

```bash
uv init --name waft --no-readme
mkdir -p src/waft/core src/waft/templates tests docs
```

### Step 3: Copy Files

```bash
# From NovaSystem-Codex directory
cp novasystem/main.py ../waft/src/waft/main.py
cp novasystem/core/substrate.py ../waft/src/waft/core/substrate.py
cp novasystem/core/memory.py ../waft/src/waft/core/memory.py
cp novasystem/templates/__init__.py ../waft/src/waft/templates/__init__.py
```

### Step 4: Create __init__.py Files

```bash
# src/waft/__init__.py
cat > src/waft/__init__.py << 'EOF'
"""
Waft - Ambient, self-modifying Meta-Framework for Python
"""

__version__ = "0.1.0"
EOF

# src/waft/core/__init__.py
cat > src/waft/core/__init__.py << 'EOF'
from .memory import MemoryManager
from .substrate import SubstrateManager

__all__ = ["MemoryManager", "SubstrateManager"]
EOF
```

### Step 5: Update pyproject.toml

The setup script includes a complete pyproject.toml. Key sections:

```toml
[project]
name = "waft"
version = "0.1.0"
dependencies = [
    "typer>=0.9.0",
    "rich>=13.0.0",
    "crewai>=0.1.0",
    "pydantic>=2.0.0",
]

[project.scripts]
waft = "waft.main:app"

[tool.setuptools]
packages = ["waft", "waft.core", "waft.templates"]
```

### Step 6: Install and Test

```bash
uv sync
uv tool install . --force
waft --help
waft new test_project
```

## Files Created

The setup will create:

- ✅ `src/waft/main.py` - CLI entry point
- ✅ `src/waft/core/substrate.py` - uv commands
- ✅ `src/waft/core/memory.py` - _pyrite structure
- ✅ `src/waft/templates/__init__.py` - Template writer
- ✅ `pyproject.toml` - Project configuration
- ✅ `README.md` - Documentation
- ✅ `LICENSE` - MIT license
- ✅ `.gitignore` - Git ignore rules

## Testing

After setup:

```bash
# Test CLI
waft --help

# Test new command
cd /tmp
waft new test_waft_project

# Verify structure
cd test_waft_project
waft verify
ls -la _pyrite/
```

## Push to GitHub

```bash
cd ~/Code/active/waft
git add .
git commit -m "Initial Waft framework v0.1.0"
git branch -M main
git push -u origin main
```

## Next Steps

1. ✅ Run setup script or manual setup
2. ✅ Test locally
3. ✅ Push to GitHub
4. ⏳ Optional: Publish to PyPI

---

**Status**: Ready to extract
**Script**: `setup_waft_repo.sh`
**Location**: `/Users/ctavolazzi/Code/active/NovaSystem-Codex/`

