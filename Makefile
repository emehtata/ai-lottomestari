.PHONY: venv install run dev clean clean-all help activate azure-deploy azure-zip

VENV = .venv
PYTHON = $(VENV)/bin/python
PIP = $(VENV)/bin/pip

help:
	@echo "AI Lottomestari - Makefile Commands"
	@echo "===================================="
	@echo "make venv         - Create virtual environment"
	@echo "make install      - Install dependencies in .venv"
	@echo "make run          - Run the Flask application"
	@echo "make dev          - Run in development mode"
	@echo "make activate     - Show command to activate .venv"
	@echo "make azure-zip    - Create deployment zip for Azure"
	@echo "make azure-deploy - Deploy to Azure (requires Azure CLI)"
	@echo "make clean        - Remove Python cache files"
	@echo "make clean-all    - Remove .venv and cache files"
	@echo "make help         - Show this help message"

venv:
	@if [ ! -d "$(VENV)" ]; then \
		python3 -m venv $(VENV); \
		echo "Virtual environment created in $(VENV)"; \
	else \
		echo "Virtual environment already exists in $(VENV)"; \
	fi
	@echo "Activate with: source $(VENV)/bin/activate"

install: venv
	$(PIP) install --upgrade pip
	$(PIP) install -r requirements.txt
	@echo "Dependencies installed in $(VENV)"

activate:
	@echo "Run this command to activate the virtual environment:"
	@echo "source $(VENV)/bin/activate"

run:
	$(PYTHON) app.py

dev:
	@if [ ! -d "$(VENV)" ]; then \
		echo "Error: .venv not found. Run 'make install' first."; \
		exit 1; \
	fi
	FLASK_ENV=development $(PYTHON) app.py

clean:
	find . -type d -name "__pycache__" -exec rm -rf {} +
	find . -type f -name "*.pyc" -delete
	find . -type f -name "*.pyo" -delete
	find . -type f -name "*.log" -delete

clean-all: clean
	rm -rf $(VENV)

azure-zip:
	@echo "Creating deployment package..."
	zip -r app.zip . -x ".venv/*" ".git/*" "__pycache__/*" "*.pyc" "*.pyo" ".gitignore" "AZURE_DEPLOYMENT.md" "README.md" "Makefile"
	@echo "Created app.zip - ready for Azure deployment"

azure-deploy: azure-zip
	@echo "Deploying to Azure..."
	@if [ -f settings.sh ]; then \
		echo "Loading settings from settings.sh..."; \
		. ./settings.sh; \
	fi
	@if [ -z "$(AZURE_RESOURCE_GROUP)" ] || [ -z "$(AZURE_WEBAPP_NAME)" ]; then \
		echo "Error: Set environment variables:"; \
		echo "  1. Copy settings.sh.example to settings.sh"; \
		echo "  2. Edit settings.sh with your Azure details"; \
		echo "  3. Run: source settings.sh"; \
		echo "Or set manually:"; \
		echo "  export AZURE_RESOURCE_GROUP=your-resource-group"; \
		echo "  export AZURE_WEBAPP_NAME=your-webapp-name"; \
		exit 1; \
	fi
	az webapp deployment source config-zip \
		--resource-group $(AZURE_RESOURCE_GROUP) \
		--name $(AZURE_WEBAPP_NAME) \
		--src app.zip
	@echo "Deployment complete!"
