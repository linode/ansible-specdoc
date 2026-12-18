PYTHON ?= python3

test:
	pytest -s

black:
	black tests ansible_specdoc scripts

isort:
	isort tests ansible_specdoc scripts

autoflake:
	autoflake tests ansible_specdoc scripts

format: black isort autoflake

lint:
	pylint tests ansible_specdoc scripts
	isort --check-only tests ansible_specdoc scripts
	autoflake --check tests ansible_specdoc scripts
	black --check --verbose tests ansible_specdoc scripts

deps:
	$(PYTHON) -m pip install -e ".[dev]"

create-version:
	@$(PYTHON) scripts/write_version.py

build: deps
	$(MAKE) create-version
	$(PYTHON) -m build --sdist --wheel

install: clean_dist build
	$(PYTHON) -m pip install --force-reinstall dist/*.whl

clean_dist:
	rm -rf dist ansible_specdoc.egg-info build

.PHONY: test black isort autoflake format lint deps create-version build install clean_dist
