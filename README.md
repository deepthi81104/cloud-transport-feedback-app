# 🚌 Transport Feedback App

A full-stack web application built with Next.js, TypeScript, and Prisma for managing transport feedback with role-based authentication (Admin/Student).

## ✨ Features

- 🔐 **Authentication System** - Login/Signup with role-based access
- 👨‍💼 **Admin Panel** - Manage users and feedback
- 🎓 **Student Panel** - Submit and view transport feedback
- 🗄️ **Database Integration** - PostgreSQL with Prisma ORM
- 🐳 **Docker Support** - Containerized deployment
- 🚀 **CI/CD Pipeline** - Azure DevOps automation
- 📱 **Responsive Design** - Mobile-friendly interface

## 🛠️ Tech Stack

- **Frontend**: Next.js 15, TypeScript, Tailwind CSS
- **Backend**: Next.js API Routes
- **Database**: PostgreSQL with Prisma ORM
- **Authentication**: bcryptjs for password hashing
- **Deployment**: Docker, Azure DevOps, Azure App Service
- **Development**: ESLint, Prettier, Hot Reload

## 🚀 Quick Start

### Prerequisites

- Node.js 18.x or higher
- npm or yarn
- Docker (optional)
- PostgreSQL (for production)

### Local Development

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd cloud-web
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Set up environment variables**
   ```bash
   cp env.example .env.local
   # Edit .env.local with your database URL
   ```

4. **Set up the database**
   ```bash
   npm run db:generate
   npm run db:migrate
   ```

5. **Start the development server**
   ```bash
   npm run dev
   ```

6. **Open your browser**
   Navigate to [http://localhost:3000](http://localhost:3000)

### Docker Development

1. **Start with Docker Compose**
   ```bash
   npm run docker:dev
   ```

2. **Build and run manually**
   ```bash
   npm run docker:build
   npm run docker:run
   ```

## 📁 Project Structure

```
cloud-web/
├── src/
│   ├── app/                 # Next.js App Router
│   │   ├── api/            # API routes
│   │   ├── admin/          # Admin panel
│   │   ├── student/        # Student panel
│   │   ├── login/          # Login page
│   │   └── signup/         # Signup page
│   ├── contexts/           # React contexts
│   └── lib/               # Utility functions
├── prisma/                # Database schema and migrations
├── scripts/               # Deployment scripts
├── docker-compose.yml     # Docker development setup
├── Dockerfile            # Production container
├── Dockerfile.dev        # Development container
├── azure-pipelines.yml   # CI/CD pipeline
└── DEPLOYMENT.md         # Deployment guide
```

## 🔧 Available Scripts

### Development
- `npm run dev` - Start development server
- `npm run build` - Build for production
- `npm run start` - Start production server
- `npm run lint` - Run ESLint
- `npm run lint:fix` - Fix ESLint issues
- `npm run type-check` - TypeScript type checking

### Database
- `npm run db:generate` - Generate Prisma client
- `npm run db:push` - Push schema to database
- `npm run db:migrate` - Run database migrations
- `npm run db:migrate:deploy` - Deploy migrations (production)
- `npm run db:seed` - Seed database with sample data

### Docker
- `npm run docker:build` - Build Docker image
- `npm run docker:run` - Run Docker container
- `npm run docker:dev` - Start development with Docker Compose
- `npm run docker:down` - Stop Docker Compose services

## 🔐 Authentication Flow

1. **Welcome Screen** - Choose Login or Sign Up
2. **Registration** - Create account with email, password, and role (admin/student)
3. **Login** - Authenticate with email and password
4. **Role-based Routing**:
   - Admin → Admin Panel (`/admin`)
   - Student → Student Panel (`/student`)

## 🗄️ Database Schema

### User Model
```prisma
model User {
  id        Int      @id @default(autoincrement())
  email     String   @unique
  password  String
  userType  String   // "admin" or "student"
  createdAt DateTime @default(now())
  updatedAt DateTime @updatedAt
}
```

### Post Model
```prisma
model Post {
  id        Int      @id @default(autoincrement())
  title     String
  content   String
  published Boolean  @default(false)
  createdAt DateTime @default(now())
  updatedAt DateTime @updatedAt
}
```

## 🚀 Deployment

### Azure DevOps CI/CD

The project includes a complete CI/CD pipeline with:

1. **Build Stage**:
   - Install dependencies
   - Run linting and type checking
   - Build application
   - Build and push Docker image

2. **Deploy Stage**:
   - Deploy to Azure App Service
   - Configure environment variables
   - Health check deployment

See [DEPLOYMENT.md](./DEPLOYMENT.md) for detailed setup instructions.

### Environment Variables

#### Development
```env
DATABASE_URL="file:./dev.db"
NODE_ENV="development"
PORT=3000
```

#### Production
```env
DATABASE_URL="postgresql://user:pass@host:5432/db?sslmode=require"
NODE_ENV="production"
NEXTAUTH_URL="https://your-app.azurewebsites.net"
NEXTAUTH_SECRET="your-secret-key"
```

## 🧪 Testing

### Health Check
```bash
curl http://localhost:3000/api/health
```

### API Endpoints

- `GET /api/health` - Application health check
- `POST /api/auth/login` - User login
- `POST /api/auth/signup` - User registration
- `GET /api/posts` - Get all posts
- `POST /api/posts` - Create post
- `GET /api/posts/[id]` - Get specific post
- `PUT /api/posts/[id]` - Update post
- `DELETE /api/posts/[id]` - Delete post

## 🔧 Configuration

### Next.js Configuration
- Standalone output for Docker optimization
- TypeScript support
- ESLint integration
- Tailwind CSS

### Prisma Configuration
- PostgreSQL for production
- SQLite for development
- Automatic migrations
- Type-safe database access

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🆘 Support

If you encounter any issues or have questions:

1. Check the [DEPLOYMENT.md](./DEPLOYMENT.md) for deployment issues
2. Review the troubleshooting section
3. Open an issue in the repository
4. Check the application logs

## 🎯 Roadmap

- [ ] Add email notifications
- [ ] Implement real-time updates
- [ ] Add file upload for feedback
- [ ] Mobile app development
- [ ] Advanced analytics dashboard
- [ ] Multi-language support

---

**Built with ❤️ using Next.js, TypeScript, and Azure DevOps**