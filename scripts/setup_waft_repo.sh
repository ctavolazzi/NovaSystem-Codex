#!/bin/bash
# Setup script for Waft standalone repository
# Run this from the NovaSystem-Codex directory

set -e

WAFT_REPO_PATH="${1:-../waft}"

echo "🌊 Setting up Waft repository at: $WAFT_REPO_PATH"

# Create directory if it doesn't exist
mkdir -p "$WAFT_REPO_PATH"
cd "$WAFT_REPO_PATH"

# Initialize git if not already
if [ ! -d .git ]; then
    git init
    git remote add origin https://github.com/ctavolazzi/waft.git 2>/dev/null || true
fi

# Initialize uv project
echo "→ Initializing uv project..."
uv init --name waft --no-readme

# Create source structure
echo "→ Creating source structure..."
mkdir -p src/waft/core src/waft/templates tests docs

# Copy files from NovaSystem-Codex
NOVA_PATH="../NovaSystem-Codex"

echo "→ Copying Waft framework files..."
cp "$NOVA_PATH/novasystem/main.py" src/waft/main.py
cp "$NOVA_PATH/novasystem/core/substrate.py" src/waft/core/substrate.py
cp "$NOVA_PATH/novasystem/core/memory.py" src/waft/core/memory.py
cp "$NOVA_PATH/novasystem/templates/__init__.py" src/waft/templates/__init__.py

# Create __init__.py files
cat > src/waft/__init__.py << 'EOF'
"""
Waft - Ambient, self-modifying Meta-Framework for Python

The "Operating System" for projects, orchestrating:
- Environment (uv)
- Memory (_pyrite)
- Agents (crewai)
"""

__version__ = "0.1.0"
__author__ = "Waft Team"
EOF

cat > src/waft/core/__init__.py << 'EOF'
"""
Core modules for Waft framework.

- substrate: Environment management (uv)
- memory: Persistent structure (_pyrite)
"""

from .memory import MemoryManager
from .substrate import SubstrateManager

__all__ = ["MemoryManager", "SubstrateManager"]
EOF

# Imports are already relative (from .core, from .templates) which will work in waft package
echo "→ Imports are relative, no changes needed..."

# Create pyproject.toml
echo "→ Creating pyproject.toml..."
cat > pyproject.toml << 'EOF'
[build-system]
requires = ["setuptools>=45", "wheel"]
build-backend = "setuptools.build_meta"

[project]
name = "waft"
version = "0.1.0"
description = "Waft - Ambient, self-modifying Meta-Framework for Python"
readme = "README.md"
requires-python = ">=3.10"
license = {text = "MIT"}
authors = [
    {name = "Waft Team"}
]
keywords = ["meta-framework", "project-scaffolding", "uv", "python", "cli"]
classifiers = [
    "Development Status :: 3 - Alpha",
    "Intended Audience :: Developers",
    "License :: OSI Approved :: MIT License",
    "Programming Language :: Python :: 3",
    "Programming Language :: Python :: 3.10",
    "Programming Language :: Python :: 3.11",
    "Programming Language :: Python :: 3.12",
    "Topic :: Software Development :: Libraries :: Python Modules",
    "Topic :: Software Development :: Build Tools",
]

dependencies = [
    "typer>=0.9.0",
    "rich>=13.0.0",
    "crewai>=0.1.0",
    "pydantic>=2.0.0",
]

[project.optional-dependencies]
dev = [
    "pytest>=7.0.0",
    "ruff>=0.1.0",
]

[project.scripts]
waft = "waft.main:app"

[project.urls]
Homepage = "https://github.com/ctavolazzi/waft"
Repository = "https://github.com/ctavolazzi/waft"
Issues = "https://github.com/ctavolazzi/waft/issues"

[tool.setuptools]
packages = ["waft", "waft.core", "waft.templates"]

[tool.ruff]
line-length = 100
target-version = "py310"

[tool.ruff.lint]
select = ["E", "W", "F", "I", "B", "C4", "UP"]
ignore = []

[tool.ruff.format]
quote-style = "double"
indent-style = "space"
EOF

# Create README
echo "→ Creating README.md..."
cat > README.md << 'EOF'
# Waft

> **Ambient, self-modifying Meta-Framework for Python**

Waft is the "Operating System" for your projects, gently orchestrating:
- **Environment** (`uv`) - Python package management
- **Memory** (`_pyrite`) - Persistent project structure
- **Agents** (`crewai`) - AI agent capabilities

## Quick Start

```bash
# Install Waft
uv tool install waft

# Create a new project
waft new my_awesome_project

# Verify project structure
cd my_awesome_project
waft verify
```

## What Waft Creates

When you run `waft new <name>`, it creates:

- ✅ **uv project** - Fully configured Python project
- ✅ **_pyrite structure** - Memory folders (active/, backlog/, standards/)
- ✅ **Justfile** - Modern task runner with standard recipes
- ✅ **CI/CD** - GitHub Actions workflow for validation
- ✅ **CrewAI template** - Starter template for AI agents

## Commands

### `waft new <name>`

Creates a new project with full Waft structure:

```bash
waft new my_project
```

### `waft verify`

Verifies the project structure:

```bash
waft verify
```

Checks:
- `_pyrite` directory structure
- `uv.lock` existence
- Project configuration

## Philosophy

Waft is **ambient** - it works quietly in the background, setting up the infrastructure so you can focus on building.

Waft is **self-modifying** - projects created with Waft can evolve and adapt.

Waft is a **meta-framework** - it doesn't replace your tools, it orchestrates them.

## Installation

```bash
# Using uv (recommended)
uv tool install waft

# Or from source
git clone https://github.com/ctavolazzi/waft.git
cd waft
uv sync
uv tool install . --force
```

## Requirements

- Python 3.10+
- `uv` package manager ([install](https://github.com/astral-sh/uv))
- `just` task runner (optional, [install](https://github.com/casey/just))

## License

MIT

## Repository

https://github.com/ctavolazzi/waft
EOF

# Create .gitignore
echo "→ Creating .gitignore..."
cat > .gitignore << 'EOF'
# Python
__pycache__/
*.py[cod]
*$py.class
*.so
.Python
*.egg-info/
dist/
build/
.venv/
venv/

# IDE
.vscode/
.idea/
*.swp
*.swo

# OS
.DS_Store
Thumbs.db

# Project
*.log
.pytest_cache/
.coverage
htmlcov/
EOF

# Create LICENSE
echo "→ Creating LICENSE..."
cat > LICENSE << 'EOF'
MIT License

Copyright (c) 2026 Waft Team

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
EOF

echo ""
echo "✅ Waft repository setup complete!"
echo ""
echo "Next steps:"
echo "  1. cd $WAFT_REPO_PATH"
echo "  2. uv sync"
echo "  3. uv tool install . --force"
echo "  4. waft new test_project  # Test it!"
echo "  5. git add ."
echo "  6. git commit -m 'Initial Waft framework'"
echo "  7. git push -u origin main"
echo ""

