.PHONY: help install lint format typecheck test check clean

help:
	@echo "Comandos disponíveis:"
	@echo "  install    - instala dependências"
	@echo "  lint       - roda ruff"
	@echo "  format     - formata código"
	@echo "  typecheck  - roda mypy"
	@echo "  test       - roda pytest"
	@echo "  check      - roda tudo"
	@echo "  clean      - limpa caches"

install:
	uv sync

lint:
	uv run ruff check .

format:
	uv run ruff format .

typecheck:
	uv run mypy .

test:
	uv run pytest

check: lint typecheck test

clean:
	rm -rf .mypy_cache .pytest_cache .ruff_cache