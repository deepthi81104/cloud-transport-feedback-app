# 📋 Quick Reference - Transport Feedback App Deployment

## 🔗 Important URLs

### Azure Services
- **Azure Portal**: https://portal.azure.com
- **Azure DevOps**: https://dev.azure.com
- **Your App (after deployment)**: https://transportfeedbackapp.azurewebsites.net

### Local Development
- **Local App**: http://localhost:3000
- **Health Check**: http://localhost:3000/api/health

## 📝 Key Information to Save

### Azure Resources (Update with your actual values)
```
Resource Group: transport-feedback-rg
ACR Name: transportfeedbackacr
ACR Login Server: transportfeedbackacr.azurecr.io
PostgreSQL Server: transportfeedbackdb.postgres.database.azure.com
App Service Name: transportfeedbackapp
Admin Username: transportadmin
Admin Password: TransportAdmin123!
```

### Service Connection Names
```
ACR Connection: acr-connection
Azure Subscription: azure-subscription
```

## 🚀 Essential Commands

### Git Commands
```bash
# Add Azure DevOps remote (replace with your URL)
git remote add origin "https://dev.azure.com/yourorg/Transport%20Feedback%20App/_git/Transport%20Feedback%20App"
git branch -M main
git push -u origin main
```

### Docker Commands
```bash
# Build and run locally
npm run docker:build
npm run docker:run

# Development with Docker Compose
npm run docker:dev
npm run docker:down
```

### Database Commands
```bash
# Generate Prisma client
npm run db:generate

# Run migrations
npm run db:migrate

# Production migration
npm run db:migrate:deploy
```

## 🔧 Pipeline Configuration

### Key Variables in azure-pipelines.yml
```yaml
dockerRegistryServiceConnection: 'acr-connection'
imageRepository: 'transport-feedback-app'
containerRegistry: 'YOUR_ACR.azurecr.io'  # UPDATE THIS
appName: 'YOUR_APP_NAME'                   # UPDATE THIS
```

### Environment Variables for App Service
```
NODE_ENV = production
DATABASE_URL = postgresql://transportadmin:YOUR_PASSWORD@transportfeedbackdb.postgres.database.azure.com:5432/postgres?sslmode=require
NEXTAUTH_URL = https://transportfeedbackapp.azurewebsites.net
NEXTAUTH_SECRET = your-random-secret-key-here
WEBSITES_PORT = 3000
```

## 📊 Pipeline Stages

### Build Stage
1. Install Node.js 18.x
2. Install dependencies (npm ci)
3. Build application (npm run build)
4. Run linting (npm run lint)
5. Build Docker image
6. Push to Azure Container Registry

### Deploy Stage
1. Deploy to Azure App Service
2. Configure environment variables
3. Health check deployment

## 🎯 Success Checklist

### Before Starting
- [ ] Azure account with active subscription
- [ ] All resource names are unique
- [ ] Passwords saved securely

### During Setup
- [ ] All Azure resources created
- [ ] Service connections configured
- [ ] Pipeline variables updated
- [ ] Code pushed to Azure DevOps

### After Deployment
- [ ] Pipeline shows as successful
- [ ] App loads at Azure URL
- [ ] Authentication works
- [ ] Database connections work

## 🆘 Troubleshooting Quick Fixes

### Pipeline Fails
1. Check service connection names match exactly
2. Verify ACR and App Service names are correct
3. Ensure all environment variables are set

### App Won't Load
1. Check App Service logs in Azure Portal
2. Verify environment variables in App Service Configuration
3. Test database connection string

### Database Issues
1. Ensure PostgreSQL allows Azure services
2. Check firewall rules
3. Verify connection string format

## 📞 Support Resources

### Documentation
- `NEXT-STEPS.md` - Complete deployment guide
- `DEPLOYMENT.md` - Detailed troubleshooting
- `deployment-checklist.md` - Step-by-step checklist

### Azure Documentation
- [Azure DevOps Pipelines](https://docs.microsoft.com/en-us/azure/devops/pipelines/)
- [Azure App Service](https://docs.microsoft.com/en-us/azure/app-service/)
- [Azure Container Registry](https://docs.microsoft.com/en-us/azure/container-registry/)

---

**🎯 Goal: Get your pipeline visible and running in Azure DevOps!**
