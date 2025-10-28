# Azure Setup Guide - Step by Step

## 🎯 Goal: Get your Transport Feedback App deployed with Azure DevOps pipeline

## Step 1: Create Azure Resources via Azure Portal

### 1.1 Azure Container Registry (ACR)
1. Go to [Azure Portal](https://portal.azure.com)
2. Click "Create a resource" → "Containers" → "Container Registry"
3. Fill in:
   - **Subscription**: Your subscription
   - **Resource Group**: Create new "transport-feedback-rg"
   - **Registry Name**: `transportfeedbackacr` (must be globally unique)
   - **Location**: Choose closest to you
   - **SKU**: Basic
4. Click "Review + Create" → "Create"
5. **Note down**: Registry login server (e.g., `transportfeedbackacr.azurecr.io`)

### 1.2 Azure Database for PostgreSQL
1. Go to "Create a resource" → "Databases" → "Azure Database for PostgreSQL"
2. Choose "Flexible Server"
3. Fill in:
   - **Resource Group**: Same as above
   - **Server Name**: `transportfeedbackdb`
   - **Admin Username**: `transportadmin`
   - **Password**: Create a strong password (save it!)
   - **Location**: Same as ACR
4. **Compute + Storage**:
   - **Compute Tier**: Burstable
   - **Size**: Standard_B1ms (1 vCore, 2 GB RAM)
   - **Storage**: 32 GB
5. **Networking**: Allow access to Azure services
6. Click "Review + Create" → "Create"

### 1.3 Azure App Service
1. Go to "Create a resource" → "Web" → "Web App"
2. Fill in:
   - **Resource Group**: Same as above
   - **Name**: `transportfeedbackapp` (must be globally unique)
   - **Runtime Stack**: Docker Container
   - **Operating System**: Linux
   - **Region**: Same as above
   - **SKU and Size**: Free F1 (for testing)
3. Click "Review + Create" → "Create"

## Step 2: Azure DevOps Setup

### 2.1 Create Azure DevOps Project
1. Go to [Azure DevOps](https://dev.azure.com)
2. Create new organization if needed
3. Create new project: "Transport Feedback App"
4. Choose "Git" for version control

### 2.2 Push Your Code to Azure DevOps
1. In your Azure DevOps project, go to "Repos"
2. Click "Clone" and copy the URL
3. In your local project, run:
   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   git remote add origin <your-azure-devops-repo-url>
   git push -u origin main
   ```

## Step 3: Configure Service Connections

### 3.1 ACR Service Connection
1. In Azure DevOps project, go to "Project Settings" → "Service connections"
2. Click "New service connection" → "Docker Registry"
3. Fill in:
   - **Docker Registry**: Azure Container Registry
   - **Azure subscription**: Select your subscription
   - **Azure container registry**: Select your ACR
   - **Service connection name**: `acr-connection`
4. Click "Save"

### 3.2 Azure Subscription Service Connection
1. Create new service connection → "Azure Resource Manager"
2. Choose "Service principal (automatic)"
3. Fill in:
   - **Subscription**: Select your subscription
   - **Resource group**: transport-feedback-rg
   - **Service connection name**: `azure-subscription`
4. Click "Save"

## Step 4: Update Pipeline Configuration

### 4.1 Update azure-pipelines.yml
Replace the placeholder values with your actual Azure resource names:

```yaml
variables:
  dockerRegistryServiceConnection: 'acr-connection'
  imageRepository: 'transport-feedback-app'
  containerRegistry: 'transportfeedbackacr.azurecr.io'
  tag: '$(Build.BuildId)'
  vmImageName: 'ubuntu-latest'
```

### 4.2 Configure App Service Environment Variables
1. Go to your App Service in Azure Portal
2. Go to "Configuration" → "Application settings"
3. Add these settings:
   ```
   NODE_ENV = production
   DATABASE_URL = postgresql://transportadmin:YOUR_PASSWORD@transportfeedbackdb.postgres.database.azure.com:5432/postgres?sslmode=require
   NEXTAUTH_URL = https://transportfeedbackapp.azurewebsites.net
   NEXTAUTH_SECRET = your-random-secret-key-here
   WEBSITES_PORT = 3000
   ```

## Step 5: Create and Run Pipeline

### 5.1 Create Pipeline
1. In Azure DevOps, go to "Pipelines" → "Pipelines"
2. Click "New pipeline"
3. Choose "Azure Repos Git"
4. Select your repository
5. Choose "Existing Azure Pipelines YAML file"
6. Select the `azure-pipelines.yml` file
7. Click "Continue" → "Save"

### 5.2 Run Pipeline
1. Click "Run pipeline"
2. Select "main" branch
3. Click "Run"
4. Monitor the build progress!

## Step 6: Verify Deployment

### 6.1 Check Pipeline Status
- Go to "Pipelines" to see build status
- Click on the build to see detailed logs

### 6.2 Check Application
- Once deployed, visit: `https://transportfeedbackapp.azurewebsites.net`
- Test the authentication flow

## 🔧 Troubleshooting

### Common Issues:
1. **ACR Connection Failed**: Check service connection permissions
2. **Build Failed**: Check Dockerfile and dependencies
3. **Deploy Failed**: Verify App Service configuration
4. **App Not Loading**: Check environment variables

### Useful Commands:
```bash
# Check Azure CLI (if installed later)
az login
az acr list
az webapp list
```

## 📋 Checklist

- [ ] ACR created and noted login server
- [ ] PostgreSQL database created with credentials
- [ ] App Service created
- [ ] Azure DevOps project created
- [ ] Code pushed to Azure DevOps repo
- [ ] Service connections configured
- [ ] Pipeline created and running
- [ ] Application accessible via URL

## 🎉 Success!

Once everything is working, you'll have:
- ✅ Automated CI/CD pipeline
- ✅ Containerized application
- ✅ Production database
- ✅ Scalable web app
- ✅ Full monitoring in Azure DevOps
