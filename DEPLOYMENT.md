# Transport Feedback App - Deployment Guide

## 🚀 Azure DevOps CI/CD Pipeline Setup

### Prerequisites

1. **Azure Account** with active subscription
2. **Azure Container Registry (ACR)**
3. **Azure App Service** for hosting
4. **Azure Database for PostgreSQL**
5. **Azure DevOps** organization

### 1. Azure Resources Setup

#### Create Azure Container Registry
```bash
az acr create --resource-group myResourceGroup --name myregistry --sku Basic
```

#### Create Azure Database for PostgreSQL
```bash
az postgres flexible-server create \
  --resource-group myResourceGroup \
  --name mypostgres \
  --admin-user myadmin \
  --admin-password MyPassword123! \
  --sku-name Standard_B1ms \
  --tier Burstable \
  --storage-size 32
```

#### Create Azure App Service
```bash
az webapp create \
  --resource-group myResourceGroup \
  --plan myAppServicePlan \
  --name mywebapp \
  --deployment-container-image-name myregistry.azurecr.io/transport-feedback-app:latest
```

### 2. Azure DevOps Pipeline Configuration

#### Update Pipeline Variables
In your Azure DevOps project, update these variables in `azure-pipelines.yml`:

```yaml
variables:
  dockerRegistryServiceConnection: 'your-acr-service-connection'
  imageRepository: 'transport-feedback-app'
  containerRegistry: 'your-registry.azurecr.io'
```

#### Service Connections Setup
1. **ACR Service Connection**:
   - Go to Project Settings > Service connections
   - Create new Docker Registry connection
   - Use your ACR credentials

2. **Azure Subscription Connection**:
   - Create Azure Resource Manager service connection
   - Use Service Principal authentication

### 3. Environment Variables Configuration

#### Azure App Service Configuration
Set these application settings in Azure App Service:

```bash
NODE_ENV=production
DATABASE_URL=postgresql://username:password@your-postgres-server.postgres.database.azure.com:5432/transport_feedback?sslmode=require
NEXTAUTH_URL=https://your-app.azurewebsites.net
NEXTAUTH_SECRET=your-production-secret-key
WEBSITES_PORT=3000
```

### 4. Database Migration

#### Production Database Setup
```bash
# Connect to your PostgreSQL server
psql "postgresql://username:password@your-postgres-server.postgres.database.azure.com:5432/transport_feedback?sslmode=require"

# Run migrations
npx prisma migrate deploy

# Generate Prisma client
npx prisma generate
```

### 5. Local Development with Docker

#### Using Docker Compose
```bash
# Start development environment
docker-compose up -d

# Run database migrations
docker-compose exec app npx prisma migrate dev

# View logs
docker-compose logs -f app
```

#### Manual Docker Build
```bash
# Build production image
docker build -t transport-feedback-app .

# Run container
docker run -p 3000:3000 \
  -e DATABASE_URL="your-database-url" \
  -e NODE_ENV=production \
  transport-feedback-app
```

### 6. Pipeline Stages

#### Build Stage
- ✅ Install Node.js 18.x
- ✅ Install dependencies
- ✅ Build application
- ✅ Run linting
- ✅ Build Docker image
- ✅ Push to Azure Container Registry

#### Deploy Stage
- ✅ Deploy to Azure App Service
- ✅ Configure environment variables
- ✅ Health check deployment

### 7. Monitoring and Logs

#### Azure App Service Logs
```bash
# Stream logs
az webapp log tail --name mywebapp --resource-group myResourceGroup

# Download logs
az webapp log download --name mywebapp --resource-group myResourceGroup
```

#### Application Insights
Enable Application Insights for monitoring:
- Performance monitoring
- Error tracking
- User analytics

### 8. Security Best Practices

#### Environment Variables
- ✅ Use Azure Key Vault for sensitive data
- ✅ Rotate secrets regularly
- ✅ Never commit secrets to repository

#### Database Security
- ✅ Enable SSL connections
- ✅ Use connection pooling
- ✅ Regular backups

#### Container Security
- ✅ Use non-root user in Dockerfile
- ✅ Keep base images updated
- ✅ Scan images for vulnerabilities

### 9. Troubleshooting

#### Common Issues

1. **Build Failures**:
   - Check Node.js version compatibility
   - Verify all dependencies are installed
   - Check for TypeScript errors

2. **Database Connection Issues**:
   - Verify DATABASE_URL format
   - Check firewall rules
   - Ensure SSL is properly configured

3. **Deployment Issues**:
   - Check service connection permissions
   - Verify environment variables
   - Check container registry access

#### Health Checks
```bash
# Check application health
curl https://your-app.azurewebsites.net/api/health

# Check database connection
curl https://your-app.azurewebsites.net/api/status
```

### 10. Rollback Strategy

#### Manual Rollback
```bash
# Deploy previous version
az webapp config container set \
  --name mywebapp \
  --resource-group myResourceGroup \
  --docker-custom-image-name myregistry.azurecr.io/transport-feedback-app:previous-tag
```

#### Automated Rollback
- Configure deployment slots for blue-green deployment
- Use Azure DevOps release gates
- Implement health checks for automatic rollback

---

## 📋 Quick Start Checklist

- [ ] Azure resources created (ACR, PostgreSQL, App Service)
- [ ] Service connections configured in Azure DevOps
- [ ] Pipeline variables updated
- [ ] Environment variables set in App Service
- [ ] Database migrated
- [ ] Pipeline triggered and successful
- [ ] Application accessible via URL
- [ ] Health checks passing

## 🔗 Useful Links

- [Azure DevOps Documentation](https://docs.microsoft.com/en-us/azure/devops/)
- [Azure Container Registry](https://docs.microsoft.com/en-us/azure/container-registry/)
- [Azure App Service](https://docs.microsoft.com/en-us/azure/app-service/)
- [Next.js Deployment](https://nextjs.org/docs/deployment)
- [Prisma Documentation](https://www.prisma.io/docs/)
