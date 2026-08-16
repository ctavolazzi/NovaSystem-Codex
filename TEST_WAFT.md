# Testing Waft Framework

## Quick Test Instructions

Since there's a shell issue, here's how to test manually:

### 1. Verify Installation

```bash
# Check if waft is installed
which waft
waft --help
```

### 2. Test in Clean Directory

```bash
# Create a clean test directory
cd ~/Code/active
mkdir waft_test_clean
cd waft_test_clean

# Run waft new
waft new my_awesome_project
```

### 3. Expected Output

You should see:
```
🌊 Waft - Creating project: my_awesome_project

→ Initializing uv project...
✅ uv project initialized
→ Creating _pyrite memory structure...
✅ _pyrite structure created
→ Writing templates...
✅ Templates written

┌─────────────────────────────────────────────────────────┐
│ Project 'my_awesome_project' created successfully!       │
│                                                          │
│ Next steps:                                             │
│   cd my_awesome_project                                 │
│   just setup    # Install dependencies                  │
│   just verify   # Run validation                        │
│   waft verify   # Verify structure                      │
└─────────────────────────────────────────────────────────┘
```

### 4. Verify Project Structure

```bash
cd my_awesome_project
ls -la

# Should see:
# - pyproject.toml
# - _pyrite/
#   - active/
#   - backlog/
#   - standards/
# - .github/workflows/ci.yml
# - Justfile
# - src/agents.py
```

### 5. Test Verify Command

```bash
# From inside the project
waft verify

# Should show:
# ✅ _pyrite structure is valid
# ✅ uv.lock exists (after running uv sync)
```

### 6. Test Templates

```bash
# Check Justfile
cat Justfile

# Check CI workflow
cat .github/workflows/ci.yml

# Check agents template
cat src/agents.py
```

## Troubleshooting

If you get "Project is already initialized" error:
- Make sure you're in a clean directory (no pyproject.toml)
- Or use a different project name

If directory creation fails:
- Check permissions on the target directory
- Make sure uv is installed and in PATH

## Files Created

The `waft new` command should create:
1. ✅ `pyproject.toml` - Project configuration
2. ✅ `_pyrite/active/` - Current work folder
3. ✅ `_pyrite/backlog/` - Future work folder
4. ✅ `_pyrite/standards/` - Standards folder
5. ✅ `.github/workflows/ci.yml` - CI/CD pipeline
6. ✅ `Justfile` - Task runner
7. ✅ `src/agents.py` - CrewAI starter template

