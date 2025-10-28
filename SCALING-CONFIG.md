# Scaling and Configuration Management

## Scaling Strategy

### Auto-Scaling Configuration

**Platform**: Azure App Service
**Current Plan**: B1 (Basic) - 1 vCore, 1.75 GB RAM

### Horizontal Scaling (Scale Out)

**Manual Scaling:**
- **Azure Portal** → App Service → Scale out (App Service Plan)
- **Instance Count**: Can scale from 1 to 3 instances
- **Load Balancing**: Automatic across instances

**Auto-Scaling Rules (Recommended for Production):**
```yaml
Metric: CPU Percentage
- Scale out when CPU > 70% for 5 minutes
- Scale in when CPU < 30% for 10 minutes
- Min Instances: 1
- Max Instances: 3
```

```yaml
Metric: Memory Percentage
- Scale out when Memory > 80% for 5 minutes
- Scale in when Memory < 40% for 10 minutes
```

### Vertical Scaling (Scale Up)

**Available Tiers:**
- **Basic B1**: 1 core, 1.75 GB (Current)
- **Standard S1**: 1 core, 1.75 GB (Better features)
- **Premium P1v2**: 1 core, 3.5 GB (Production-grade)

**Upgrade Path**: Azure Portal → App Service → Scale up (App Service Plan)

### Database Scaling

**PostgreSQL Flexible Server:**
- **Current**: GP_Standard_D2s_v3
- **Compute Scaling**: Can upgrade to higher tiers
- **Storage Scaling**: Can increase from 32GB to 16TB
- **Connection Pooling**: Managed by Prisma

---

## Configuration Management

### Environment-Specific Configuration

**Development Environment:**
```bash
# .env (local)
DATABASE_URL=file:./dev.db
NODE_ENV=development
PORT=3000
```

**Production Environment:**
```bash
# Azure App Service Configuration
NODE_ENV=production
DATABASE_URL=postgresql://transportadmin:****@transportfeedbackdb.postgres.database.azure.com:5432/postgres?sslmode=require
NEXTAUTH_URL=https://transportfeedbackapp.azurewebsites.net
NEXTAUTH_SECRET=****
WEBSITES_PORT=3000
```

### Configuration Files

**1. Next.js Configuration (`next.config.ts`):**
```typescript
const nextConfig: NextConfig = {
  output: 'standalone',  // Optimized for Docker
  generateBuildId: async () => {
    return 'build-' + Date.now();
  },
};
```

**2. Docker Configuration (`Dockerfile`):**
```dockerfile
# Multi-stage build for optimization
FROM node:18-alpine AS base
# ... dependencies stage
# ... builder stage  
# ... production runner stage
```

**3. Docker Compose (`docker-compose.yml`):**
```yaml
version: '3.8'
services:
  app:
    build: .
    ports:
      - "3000:3000"
    environment:
      - NODE_ENV=production
```

**4. Prisma Configuration (`prisma/schema.prisma`):**
```prisma
datasource db {
  provider = "postgresql"
  url      = env("DATABASE_URL")
}
```

**5. TypeScript Configuration (`tsconfig.json`):**
```json
{
  "compilerOptions": {
    "target": "ES2017",
    "lib": ["dom", "dom.iterable", "esnext"],
    "strict": true
  }
}
```

**6. ESLint Configuration (`eslint.config.mjs`):**
```javascript
// Code quality and linting rules
```

**7. PostCSS Configuration (`postcss.config.mjs`):**
```javascript
// Tailwind CSS processing
```

### Terraform Infrastructure Configuration

**Infrastructure as Code (`main.tf`):**
```hcl
# Defines all Azure resources
- Resource Group
- Container Registry
- App Service Plan
- App Service
- PostgreSQL Database
```

### Pipeline Configuration

**CI/CD Pipeline (`azure-pipelines.yml`):**
```yaml
# Automated build and deployment
- Build triggers: Push to main branch
- Build steps: Install → Build → Docker → Deploy
- Deployment: Azure App Service
```

---

## Configuration Management Best Practices

### 1. Environment Separation
- **Local**: SQLite for development
- **Production**: PostgreSQL for persistence

### 2. Secret Management
- **Development**: `.env` file (gitignored)
- **Production**: Azure App Service settings
- **Never**: Hardcoded in code

### 3. Infrastructure as Code
- **Terraform**: All infrastructure defined as code
- **Version Controlled**: Changes tracked in Git
- **Reproducible**: Can rebuild entire stack

### 4. Container Configuration
- **Multi-stage builds**: Optimized image size
- **Environment variables**: Runtime configuration
- **Port mapping**: Flexible deployment

---

## Scaling Demonstration

### How to Demo Scaling:

**1. Show Current Configuration:**
- Azure Portal → App Service → Configuration
- Show all environment variables
- Explain separation of dev/prod

**2. Show Scaling Options:**
- Scale Out: Instance count adjustment
- Scale Up: Tier upgrade options
- Auto-scale rules (can be configured)

**3. Show Config Files:**
- `next.config.ts` - Application configuration
- `Dockerfile` - Container configuration
- `docker-compose.yml` - Multi-service configuration
- `azure-pipelines.yml` - Deployment configuration
- `main.tf` - Infrastructure configuration

**4. Explain Scaling Strategy:**
- **Horizontal**: Add more instances for traffic spikes
- **Vertical**: Upgrade to better tiers for more resources
- **Database**: Independent scaling from application
- **Container**: Stateless design allows easy scaling

---

## Cost Optimization

### Current Costs (Estimated):
- **App Service B1**: ~$13/month
- **Container Registry Basic**: ~$5/month
- **PostgreSQL Flexible**: ~$15/month
- **Total**: ~$33/month

### Scaling Cost Impact:
- **Scale Out (3 instances)**: 3x compute cost
- **Scale Up (S1)**: 2x current tier cost
- **Database Scale**: Based on tier selected

---

## Monitoring and Alerts

### Available Metrics:
- **CPU Percentage**
- **Memory Percentage**
- **HTTP Requests**
- **Response Time**
- **HTTP Status Codes**

### Recommended Alerts:
- CPU > 80% for 5 minutes
- Memory > 85% for 5 minutes
- HTTP 5xx errors > 10 in 5 minutes
- Response time > 3 seconds

---

## Summary

**Scaling Capabilities:**
- ✅ Horizontal scaling via instance count
- ✅ Vertical scaling via tier upgrades
- ✅ Database independent scaling
- ✅ Auto-scaling rules (configurable)

**Configuration Management:**
- ✅ Environment-specific configs
- ✅ Infrastructure as Code (Terraform)
- ✅ Container configuration (Docker)
- ✅ Application configuration (Next.js)
- ✅ Pipeline configuration (Azure DevOps)
- ✅ Database configuration (Prisma)

**All configurations are version-controlled, reproducible, and follow industry best practices.**






