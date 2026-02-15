
.PHONY: help install fmt lint type test cov clean docker-build docker-run

PYTHON ?= python3
PKG = tekne_tools

help:
	@echo "Targets: install fmt lint type test cov clean docker-build docker-run"

install:
	$(PYTHON) -m pip install -U pip
	$(PYTHON) -m pip install -e ".[dev]"

fmt:
	ruff check --fix .
	ruff format .
	black .

lint:
	ruff check .
	black --check .

type:
	mypy src tests

test:
	pytest

cov:
	pytest --cov=$(PKG) --cov-report=xml --cov-report=term-missing

clean:
	rm -rf .pytest_cache .mypy_cache .ruff_cache build dist *.egg-info .coverage coverage.xml

# Docker helpers
IMAGE ?= tekne_tools:dev

docker-build:
	docker build -t $(IMAGE) .

docker-run:
	docker run --rm $(IMAGE) tekne-tools --help
