.PHONY: setup venv install lint test clean

VENV=.venv

setup: venv install

venv:
	python3 -m venv $(VENV)

install:
	$(VENV)/bin/pip install --upgrade pip
	$(VENV)/bin/pip install -r requirements.txt

lint:
	$(VENV)/bin/ruff check .

test:
	$(VENV)/bin/pytest -q

clean:
	rm -rf .pytest_cache .ruff_cache
	find . -type d -name __pycache__ -prune -exec rm -rf {} +
