.PHONY: setup test lint format type clean

setup:
	python -m venv .venv
	. .venv/bin/activate && pip install -U pip && pip install -e ".[dev]"

test:
	pytest

lint:
	ruff check nnzh tests

format:
	ruff format nnzh tests

type:
	mypy nnzh

clean:
	rm -rf .pytest_cache .mypy_cache .ruff_cache **/__pycache__
