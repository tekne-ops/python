
# tekne_tools

Combined **Python library** + **CLI** scaffold.

## Quickstart

```bash
# 1) Create and activate a venv (recommended)
python3 -m venv .venv
. .venv/bin/activate

# 2) Install (plain pip)
pip install -U pip
pip install -e ".[dev]"

# 3) Run CLI
tekne-tools --help
tekne-tools hello --name "David"

# 4) Run checks
make fmt lint type test
```

## Docker

```bash
make docker-build
make docker-run
```

## GitHub Actions & Jenkins
- GitHub Actions workflow in `.github/workflows/ci.yaml`
- Jenkins pipeline in `Jenkinsfile`

## Terraform / Ansible
- Terraform under `infra/terraform` (dev & prod envs, example module)
- Ansible under `infra/ansible` (roles/app, inventories)

## Development
- `src/` layout to avoid import pitfalls
- Tooling configured in `pyproject.toml`: ruff, black, mypy, pytest
- Pre-commit hooks in `.pre-commit-config.yaml`

## License
MIT © 2026 David O. Valiente
