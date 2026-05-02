VENV := .venv
PYTHON := $(VENV)/bin/python
PIP := $(VENV)/bin/pip
PIP_COMPILE := $(VENV)/bin/pip-compile
PIP_SYNC := $(VENV)/bin/pip-sync

.PHONY: venv compile sync install clean

venv:
	python3 -m venv $(VENV)
	$(PIP) install --upgrade pip pip-tools

compile: venv
	$(PIP_COMPILE) requirements.in -o requirements.txt
	$(PIP_COMPILE) requirements-dev.in -o requirements-dev.txt

sync: requirements.txt
	$(PIP_SYNC) requirements-dev.txt

install: compile sync

clean:
	rm -rf $(VENV) requirements.txt requirements-dev.txt __pycache__
