# Waft Repository Setup

The Waft framework has been implemented in `NovaSystem-Codex` but should be extracted into its own standalone repository at [https://github.com/ctavolazzi/waft.git](https://github.com/ctavolazzi/waft.git).

## Quick Setup

I've created a setup script to automate the extraction:

```bash
cd /Users/ctavolazzi/Code/active/NovaSystem-Codex
./scripts/setup_waft_repo.sh ../waft
```

This will:
1. Clone/initialize the waft repository
2. Create the proper structure
3. Copy Waft-specific files
4. Update imports (novasystem → waft)
5. Create README, LICENSE, .gitignore
6. Set up pyproject.toml

## Manual Setup

If you prefer to set it up manually:

### 1. Clone Repository

```bash
cd ~/Code/active
git clone https://github.com/ctavolazzi/waft.git
cd waft
```

### 2. Initialize Project

```bash
uv init --name waft --no-readme
mkdir -p src/waft/core src/waft/templates
```

### 3. Copy Files

From `NovaSystem-Codex/novasystem/`:
- `main.py` → `src/waft/main.py`
- `core/substrate.py` → `src/waft/core/substrate.py`
- `core/memory.py` → `src/waft/core/memory.py`
- `templates/__init__.py` → `src/waft/templates/__init__.py`

### 4. Update Imports

Change all `novasystem.` imports to `waft.`:
- `from novasystem.core.memory` → `from waft.core.memory`
- `from novasystem.core.substrate` → `from waft.core.substrate`
- `from novasystem.templates` → `from waft.templates`

### 5. Create pyproject.toml

See `setup_waft_repo.sh` for the complete pyproject.toml configuration.

### 6. Install and Test

```bash
uv sync
uv tool install . --force
waft new test_project
```

## Repository Structure

```
waft/
├── README.md
├── LICENSE
├── pyproject.toml
├── .gitignore
├── src/
│   └── waft/
│       ├── __init__.py
│       ├── main.py
│       ├── core/
│       │   ├── __init__.py
│       │   ├── substrate.py
│       │   └── memory.py
│       └── templates/
│           └── __init__.py
└── tests/
```

## Key Changes from NovaSystem

1. **Package name**: `waft` instead of `novasystem`
2. **Focused scope**: Only Waft framework functionality
3. **Simpler deps**: Only typer, rich, crewai, pydantic
4. **Clean structure**: No legacy code

## After Setup

Once the repository is set up:

1. Test the installation:
   ```bash
   waft new test_project
   waft verify --path test_project
   ```

2. Commit and push:
   ```bash
   git add .
   git commit -m "Initial Waft framework"
   git push -u origin main
   ```

3. Publish to PyPI (optional):
   ```bash
   uv build
   uv publish
   ```

## Current Status

✅ Waft framework implemented in NovaSystem-Codex
✅ Setup script created
⏳ Ready to extract to standalone repository

