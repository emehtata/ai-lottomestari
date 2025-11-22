# Azure Deployment Guide

## Prerequisites

1. Install Azure CLI:
```bash
curl -sL https://aka.ms/InstallAzureCLIDeb | sudo bash
```

2. Login to Azure:
```bash
az login
```

## Deployment Steps

### 1. Create Resource Group (if needed)
```bash
az group create --name ai-lottomestari-rg --location westeurope
```

### 2. Create App Service Plan
```bash
az appservice plan create \
  --name ai-lottomestari-plan \
  --resource-group ai-lottomestari-rg \
  --sku B1 \
  --is-linux
```

### 3. Create Web App
```bash
az webapp create \
  --name ai-lottomestari \
  --resource-group ai-lottomestari-rg \
  --plan ai-lottomestari-plan \
  --runtime "PYTHON:3.11"
```

### 4. Configure Deployment
```bash
# Set startup command
az webapp config set \
  --resource-group ai-lottomestari-rg \
  --name ai-lottomestari \
  --startup-file "gunicorn --bind=0.0.0.0:8000 app:app"
```

### 5. Configure Deployment Settings

Create your settings file:
```bash
cp settings.sh.example settings.sh
# Edit settings.sh with your Azure resource details
```

Load the settings:
```bash
source settings.sh
```

### 6. Deploy Code
```bash
# Using the Makefile (recommended)
make azure-deploy

# Or manually using zip deployment
zip -r app.zip . -x ".venv/*" ".git/*" "__pycache__/*" "*.pyc"

az webapp deployment source config-zip \
  --resource-group ai-lottomestari-rg \
  --name ai-lottomestari \
  --src app.zip
```

### 7. View Your App
```bash
az webapp browse --name ai-lottomestari --resource-group ai-lottomestari-rg
```

Or visit: `https://ai-lottomestari.azurewebsites.net`

## Troubleshooting

View logs:
```bash
az webapp log tail --name ai-lottomestari --resource-group ai-lottomestari-rg
```

Check deployment status:
```bash
az webapp deployment list-publishing-profiles \
  --name ai-lottomestari \
  --resource-group ai-lottomestari-rg
```

## Alternative: Deploy via GitHub Actions

See `.github/workflows/azure-deploy.yml` for automated deployment.

## Clean Up Resources

When done:
```bash
az group delete --name ai-lottomestari-rg --yes --no-wait
```
