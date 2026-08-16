# Waft Repository Setup Guide

The Waft framework should be extracted into its own standalone repository at `https://github.com/ctavolazzi/waft.git`.

## Repository Structure

```
waft/
├── README.md                 # Project documentation
├── pyproject.toml            # Project configuration (standalone)
├── LICENSE                   # License file
├── .gitignore               # Git ignore rules
├── src/
│   └── waft/                # Main package (renamed from novasystem)
│       ├── __init__.py
│       ├── main.py           # CLI entry point
│       ├── core/
│       │   ├── __init__.py
│       │   ├── substrate.py  # uv commands
│       │   └── memory.py     # _pyrite structure
│       └── templates/
│           └── __init__.py   # Template writer
├── tests/                    # Test suite
└── docs/                     # Documentation
```

## Setup Steps

### 1. Clone the Repository

```bash
cd ~/Code/active
git clone https://github.com/ctavolazzi/waft.git
cd waft
```

### 2. Create Project Structure

```bash
# Initialize uv project
uv init --name waft --no-readme

# Create source structure
mkdir -p src/waft/core src/waft/templates tests docs
```

### 3. Copy Waft-Specific Files

From `NovaSystem-Codex/novasystem/`:
- `main.py` → `src/waft/main.py`
- `core/substrate.py` → `src/waft/core/substrate.py`
- `core/memory.py` → `src/waft/core/memory.py`
- `templates/__init__.py` → `src/waft/templates/__init__.py`

### 4. Update pyproject.toml

```toml
[project]
name = "waft"
version = "0.1.0"
description = "Waft - Ambient, self-modifying Meta-Framework for Python"
readme = "README.md"
requires-python = ">=3.10"
license = {text = "MIT"}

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

### 5. Update Imports

Change all imports from `novasystem.` to `waft.`:
- `from novasystem.core.memory import MemoryManager` → `from waft.core.memory import MemoryManager`
- `from novasystem.core.substrate import SubstrateManager` → `from waft.core.substrate import SubstrateManager`

### 6. Create README.md

Document the framework, its purpose, and usage.

### 7. Install and Test

```bash
uv sync
uv tool install . --force
waft new test_project
```

## Key Differences from NovaSystem

- **Standalone package**: `waft` instead of `novasystem`
- **Focused scope**: Only Waft framework functionality
- **Simpler dependencies**: Only what's needed for Waft
- **Clean structure**: No legacy code or unused components

## Migration Checklist

- [ ] Clone waft repository
- [ ] Create project structure
- [ ] Copy Waft-specific files
- [ ] Update pyproject.toml
- [ ] Update all imports (novasystem → waft)
- [ ] Create README.md
- [ ] Add LICENSE
- [ ] Add .gitignore
- [ ] Install and test
- [ ] Push to GitHub

