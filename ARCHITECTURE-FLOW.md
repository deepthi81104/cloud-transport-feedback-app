# Cloud Infrastructure Architecture Flow

## Complete Deployment Pipeline Flow

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Developer     │    │  Azure DevOps   │    │ Azure Container │    │  Azure App      │
│                 │    │                 │    │ Registry (ACR)  │    │  Service        │
└─────────────────┘    └─────────────────┘    └─────────────────┘    └─────────────────┘
         │                       │                       │                       │
         │ 1. Git Push           │                       │                       │
         │ (Code Changes)        │                       │                       │
         ├──────────────────────▶│                       │                       │
         │                       │                       │                       │
         │                       │ 2. Trigger Pipeline  │                       │
         │                       │ (azure-pipelines.yml)│                       │
         │                       ├──────────────────────▶│                       │
         │                       │                       │                       │
         │                       │ 3. Build Steps:      │                       │
         │                       │ • Install Dependencies│                       │
         │                       │ • Run Tests          │                       │
         │                       │ • Build Application  │                       │
         │                       │ • Create Docker Image│                       │
         │                       ├──────────────────────▶│                       │
         │                       │                       │                       │
         │                       │                       │ 4. Store Docker Image │
         │                       │                       │ (transport-feedback-app)│
         │                       │                       ├──────────────────────▶│
         │                       │                       │                       │
         │                       │                       │                       │ 5. Deploy Container │
         │                       │                       │                       │ (Pull Image & Deploy)│
         │                       │                       │                       │
         │                       │                       │                       │
         │                       │ 6. Live Application  │                       │
         │                       │ transportfeedbackapp  │                       │
         │                       │ .azurewebsites.net    │                       │
         │                       ◀───────────────────────┼───────────────────────┤
         │                       │                       │                       │
```

## Step-by-Step Process

### 1. **Code Push** 📝
- Developer pushes code to Azure DevOps Git repository
- Trigger: Push to `main` branch
- Repository: `Transport Feedback App`

### 2. **Azure DevOps Pipeline** 🔄
- **Trigger**: Automatically starts on code push
- **Pipeline File**: `azure-pipelines.yml`
- **Build Steps**:
  ```yaml
  - Install Node.js 18.x
  - Install dependencies (npm ci)
  - Build application (npm run build)
  - Build Docker image
  - Push to Container Registry
  - Deploy to App Service
  ```

### 3. **Docker Build** 🐳
- **Base Image**: `node:18-alpine`
- **Multi-stage Build**:
  - Stage 1: Install dependencies
  - Stage 2: Build application
  - Stage 3: Production runtime
- **Output**: Optimized container image

### 4. **Push to ACR** 📦
- **Registry**: `transportfeedbackacr.azurecr.io`
- **Repository**: `transport-feedback-app`
- **Tags**: `latest` + `Build.BuildId`
- **Authentication**: Service Connection

### 5. **Deploy to App Service** 🚀
- **Service**: `transportfeedbackapp`
- **Platform**: Linux Container
- **Configuration**: Environment variables
- **Health Check**: Automatic

### 6. **Live Application** 🌐
- **URL**: `https://transportfeedbackapp.azurewebsites.net`
- **Database**: PostgreSQL Flexible Server
- **Features**: Login, Signup, Role-based routing

---

## Infrastructure Components

```
┌─────────────────────────────────────────────────────────────────────────────────┐
│                           Azure Cloud Infrastructure                            │
├─────────────────────────────────────────────────────────────────────────────────┤
│                                                                                 │
│  ┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐             │
│  │  Azure DevOps   │    │  Azure Container│    │  Azure App      │             │
│  │                 │    │  Registry (ACR) │    │  Service        │             │
│  │ • Git Repository│    │                 │    │                 │             │
│  │ • Build Pipeline│    │ • Docker Images │    │ • Web App       │             │
│  │ • CI/CD         │    │ • Image Storage │    │ • Auto-scaling  │             │
│  └─────────────────┘    └─────────────────┘    └─────────────────┘             │
│           │                       │                       │                     │
│           │                       │                       │                     │
│  ┌─────────────────────────────────────────────────────────────────────────────┤
│  │                    PostgreSQL Flexible Server                              │
│  │                                                                             │
│  │ • Database: postgres                                                        │
│  │ • User: transportadmin                                                      │
│  │ • Connection: SSL Required                                                  │
│  │ • Schema: Users + Posts tables                                              │
│  └─────────────────────────────────────────────────────────────────────────────┘
│                                                                                 │
└─────────────────────────────────────────────────────────────────────────────────┘
```

---

## Technology Stack

### **Frontend & Backend**
- **Framework**: Next.js 15 (React + TypeScript)
- **Styling**: Tailwind CSS
- **Database ORM**: Prisma
- **Authentication**: bcryptjs

### **Infrastructure**
- **Containerization**: Docker + Docker Compose
- **Cloud Platform**: Microsoft Azure
- **CI/CD**: Azure DevOps Pipelines
- **Database**: PostgreSQL Flexible Server
- **Container Registry**: Azure Container Registry (ACR)
- **Hosting**: Azure App Service

### **Development Tools**
- **Version Control**: Git (Azure DevOps)
- **Package Manager**: npm
- **Code Quality**: ESLint + TypeScript
- **Database Management**: Prisma Studio

---

## Configuration Files

```
Project Structure:
├── azure-pipelines.yml     # CI/CD Pipeline
├── Dockerfile             # Container Build
├── docker-compose.yml     # Local Development
├── next.config.ts         # Next.js Configuration
├── prisma/
│   ├── schema.prisma      # Database Schema
│   └── migrations/        # Database Migrations
├── src/
│   ├── app/               # Next.js App Router
│   ├── lib/               # Utilities
│   └── components/        # React Components
├── .env                   # Environment Variables (Dev)
└── env.production         # Production Environment Template
```

---

## Deployment Flow Summary

**🎯 Complete Automation**: Code → Live App in minutes

1. **Developer** pushes code to Git
2. **Azure DevOps** automatically triggers pipeline
3. **Pipeline** builds and tests the application
4. **Docker** creates optimized container image
5. **ACR** stores the container image securely
6. **App Service** pulls image and deploys
7. **Users** access live application instantly

**🔄 Zero-Downtime Deployment**: Rolling updates ensure continuous availability

**📊 Monitoring**: Built-in Azure monitoring for performance and health

**🔒 Security**: SSL/TLS encryption, secure container registry, managed database

---

## Key Benefits

✅ **Fully Automated**: Push code → Live app automatically  
✅ **Scalable**: Auto-scaling based on demand  
✅ **Secure**: Enterprise-grade security  
✅ **Cost-Effective**: Pay-as-you-go pricing  
✅ **Reliable**: 99.9% uptime SLA  
✅ **Modern**: Latest technologies and best practices

---

*This architecture demonstrates a complete cloud-native application deployment pipeline using Azure services, perfect for production workloads and scalable web applications.*






