# 🚀 Deployment Checklist - Transport Feedback App

## Phase 1: Azure Resources Setup
- [ ] **Azure Portal Access**
  - [ ] Login to [portal.azure.com](https://portal.azure.com)
  - [ ] Verify you have an active subscription

- [ ] **Azure Container Registry**
  - [ ] Create ACR named `transportfeedbackacr` (or similar)
  - [ ] Note down the login server URL
  - [ ] Enable admin access

- [ ] **PostgreSQL Database**
  - [ ] Create PostgreSQL Flexible Server
  - [ ] Server name: `transportfeedbackdb`
  - [ ] Admin: `transportadmin`
  - [ ] Save the password securely
  - [ ] Allow access to Azure services

- [ ] **App Service**
  - [ ] Create Web App named `transportfeedbackapp`
  - [ ] Choose Linux runtime
  - [ ] Select Free F1 tier for testing
  - [ ] Configure for Docker containers

## Phase 2: Azure DevOps Setup
- [ ] **Azure DevOps Organization**
  - [ ] Go to [dev.azure.com](https://dev.azure.com)
  - [ ] Create new organization if needed

- [ ] **Project Creation**
  - [ ] Create new project: "Transport Feedback App"
  - [ ] Choose Git for version control
  - [ ] Set visibility (Private recommended)

- [ ] **Repository Setup**
  - [ ] Copy the clone URL from Azure DevOps
  - [ ] Run `prepare-git.ps1` script
  - [ ] Add remote origin and push code

## Phase 3: Service Connections
- [ ] **ACR Service Connection**
  - [ ] Go to Project Settings → Service connections
  - [ ] Create Docker Registry connection
  - [ ] Name: `acr-connection`
  - [ ] Select your ACR

- [ ] **Azure Subscription Connection**
  - [ ] Create Azure Resource Manager connection
  - [ ] Name: `azure-subscription`
  - [ ] Use Service Principal (automatic)
  - [ ] Select your subscription and resource group

## Phase 4: Pipeline Configuration
- [ ] **Update Pipeline Variables**
  - [ ] Edit `azure-pipelines.yml`
  - [ ] Update ACR login server URL
  - [ ] Update app service name
  - [ ] Update database URL with real password

- [ ] **Create Pipeline**
  - [ ] Go to Pipelines → New Pipeline
  - [ ] Select Azure Repos Git
  - [ ] Choose existing YAML file
  - [ ] Select `azure-pipelines.yml`

## Phase 5: Environment Variables
- [ ] **App Service Configuration**
  - [ ] Go to App Service → Configuration
  - [ ] Add application settings:
    - [ ] `NODE_ENV` = `production`
    - [ ] `DATABASE_URL` = `postgresql://transportadmin:PASSWORD@transportfeedbackdb.postgres.database.azure.com:5432/postgres?sslmode=require`
    - [ ] `NEXTAUTH_URL` = `https://transportfeedbackapp.azurewebsites.net`
    - [ ] `NEXTAUTH_SECRET` = `your-random-secret`
    - [ ] `WEBSITES_PORT` = `3000`

## Phase 6: Database Setup
- [ ] **Database Migration**
  - [ ] Connect to PostgreSQL server
  - [ ] Create database if needed
  - [ ] Run Prisma migrations
  - [ ] Generate Prisma client

## Phase 7: Deployment & Testing
- [ ] **Run Pipeline**
  - [ ] Trigger pipeline manually
  - [ ] Monitor build progress
  - [ ] Check for any errors

- [ ] **Verify Deployment**
  - [ ] Visit app URL: `https://transportfeedbackapp.azurewebsites.net`
  - [ ] Test welcome screen
  - [ ] Test signup flow
  - [ ] Test login flow
  - [ ] Test admin/student panels

## Phase 8: Monitoring & Success
- [ ] **Pipeline Success**
  - [ ] Build stage completed
  - [ ] Deploy stage completed
  - [ ] No errors in logs

- [ ] **Application Working**
  - [ ] App loads successfully
  - [ ] Authentication works
  - [ ] Database connections work
  - [ ] Role-based routing works

## 🎉 Success Criteria
- [ ] Pipeline visible and running in Azure DevOps
- [ ] Application deployed and accessible
- [ ] Full authentication flow working
- [ ] Database connected and functional
- [ ] Admin and Student panels accessible

## 🔧 Troubleshooting
- [ ] Check Azure DevOps pipeline logs
- [ ] Verify service connection permissions
- [ ] Check App Service logs
- [ ] Verify environment variables
- [ ] Test database connectivity

## 📞 Support
If you encounter issues:
1. Check the pipeline logs in Azure DevOps
2. Review the troubleshooting section in `DEPLOYMENT.md`
3. Verify all resource names match your configuration
4. Ensure all service connections are properly configured

---
**Target: Complete deployment with visible pipeline in Azure DevOps** 🎯
