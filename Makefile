# Makefile
.PHONY: install run migrate test lint shell clean

install:
	uv sync

run:
	uv run python manage.py runserver

migrate:
	uv run python manage.py makemigrations
	uv run python manage.py migrate

test:
	uv run pytest --cov=. --cov-report=html      # was --cov=apps

lint:
	uv run ruff check .                          # was ruff check apps/
	uv run ruff format .

shell:
	uv run python manage.py shell_plus

clean:
	find . -type f -name '*.pyc' -delete
	find . -type d -name '__pycache__' -delete
