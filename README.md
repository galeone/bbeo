# bbeo

## Setup

```bash
make install
```

Creates `.venv`, compiles `requirements*.txt` from the `.in` files, and installs all dependencies.

## Workflow

**Add or remove a dependency** — edit `requirements.in` (or `requirements-dev.in` for dev-only), then recompile and sync:

```bash
make compile
make sync
```

**After cloning or pulling changes** to the `.in` files:

```bash
make install
```

**Open in VSCode** — open `bbeo.code-workspace`; the Python interpreter is automatically set to `.venv/bin/python`.

## Makefile targets

| Target | Description |
|---|---|
| `make venv` | Create `.venv` and install pip-tools |
| `make compile` | Recompile `requirements*.txt` from `.in` files |
| `make sync` | Sync installed packages to match compiled files |
| `make install` | `compile` + `sync` (default after clone) |
| `make clean` | Remove `.venv` and compiled requirements files |
