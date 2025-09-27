# Secure & Intelligent Personal Finance Manager

A comprehensive personal finance management application with AI-powered anomaly detection, end-to-end encryption, and offline capabilities. Built with React, Node.js, and SQLite.

## 🌟 Features

### 🔐 Security & Privacy
- **End-to-end encryption** for all sensitive financial data
- **Zero-knowledge architecture** - your data is encrypted before leaving your device
- **Secure authentication** with JWT tokens and refresh token rotation
- **Rate limiting** and security headers to prevent attacks
- **Data anonymization** for analytics while preserving privacy

### 🤖 AI-Powered Anomaly Detection
- **Machine learning algorithms** to detect unusual spending patterns
- **Statistical analysis** using Z-score and clustering techniques
- **Real-time fraud detection** with configurable sensitivity
- **Pattern recognition** across categories, time periods, and amounts
- **Automated alerts** for suspicious transactions

### 📱 Modern User Experience
- **Responsive design** that works on desktop, tablet, and mobile
- **Offline-first architecture** with service worker support
- **Real-time updates** and live data synchronization
- **Intuitive dashboard** with comprehensive financial overview
- **Interactive charts** and visualizations using Recharts

### 💰 Financial Management
- **Transaction tracking** for income and expenses
- **Budget management** with spending alerts and progress tracking
- **Category organization** with customizable icons and colors
- **Financial analytics** with trends and insights
- **Export/import** capabilities for data portability

### 🌐 Offline Support
- **Service worker** for offline functionality
- **Local data storage** with IndexedDB
- **Sync when online** with conflict resolution
- **Offline transaction creation** and editing
- **Progressive Web App** capabilities

## 🚀 Quick Start

### Prerequisites
- Node.js 16+ 
- npm or yarn
- Git

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd finance
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Set up environment variables**
   ```bash
   cp env.example .env
   ```
   Edit `.env` with your configuration:
   ```env
   PORT=5000
   JWT_SECRET=your-super-secret-jwt-key-here
   ENCRYPTION_KEY=your-32-character-encryption-key
   BCRYPT_ROUNDS=12
   DB_PATH=./data/finance.db
   ```

4. **Start the development servers**
   ```bash
   npm run dev
   ```

5. **Access the application**
   - Frontend: http://localhost:3000
   - Backend API: http://localhost:5000

### Production Deployment

1. **Build the application**
   ```bash
   npm run build
   ```

2. **Start the production server**
   ```bash
   npm start
   ```

## 🏗️ Architecture

### Backend (Node.js + Express)
- **RESTful API** with comprehensive endpoints
- **SQLite database** with encrypted data storage
- **JWT authentication** with refresh token support
- **Rate limiting** and security middleware
- **Machine learning** anomaly detection service
- **Data encryption** at rest and in transit

### Frontend (React)
- **Modern React** with hooks and context
- **React Router** for navigation
- **Recharts** for data visualization
- **Service Worker** for offline support
- **Responsive design** with Tailwind CSS
- **Real-time updates** with optimistic UI

### Database Schema
- **Users** - Authentication and encryption keys
- **Transactions** - Financial transactions with encryption
- **Categories** - Income and expense categories
- **Budgets** - Spending limits and tracking
- **Anomaly Detections** - AI-detected suspicious activities
- **User Preferences** - Settings and configurations

## 🔧 API Endpoints

### Authentication
- `POST /api/auth/register` - User registration
- `POST /api/auth/login` - User login
- `POST /api/auth/refresh` - Token refresh
- `POST /api/auth/logout` - User logout

### Transactions
- `GET /api/transactions` - Get transactions (paginated)
- `POST /api/transactions` - Create transaction
- `PUT /api/transactions/:id` - Update transaction
- `DELETE /api/transactions/:id` - Delete transaction
- `GET /api/transactions/stats` - Get transaction statistics

### Budgets
- `GET /api/budgets` - Get budgets
- `POST /api/budgets` - Create budget
- `PUT /api/budgets/:id` - Update budget
- `DELETE /api/budgets/:id` - Delete budget
- `GET /api/budgets/analytics` - Get budget analytics

### Anomaly Detection
- `GET /api/anomaly` - Get detected anomalies
- `PUT /api/anomaly/:id/resolve` - Resolve anomaly
- `GET /api/anomaly/stats` - Get anomaly statistics

### Analytics
- `GET /api/analytics/overview` - Financial overview
- `GET /api/analytics/spending-patterns` - Spending analysis
- `GET /api/analytics/health-score` - Financial health score

## 🛡️ Security Features

### Data Encryption
- **AES-256-CBC** encryption for sensitive data
- **Unique encryption keys** per user
- **Salt-based password hashing** with bcrypt
- **Secure key generation** using crypto.randomBytes

### Authentication & Authorization
- **JWT tokens** with configurable expiration
- **Refresh token rotation** for enhanced security
- **Rate limiting** to prevent brute force attacks
- **CORS protection** with configurable origins

### Privacy Protection
- **Local data processing** for anomaly detection
- **No third-party tracking** or analytics
- **Data minimization** - only collect necessary information
- **User control** over data export and deletion

## 🤖 Anomaly Detection

The application uses multiple machine learning techniques to detect suspicious activities:

### Statistical Methods
- **Z-score analysis** for outlier detection
- **Standard deviation** based thresholds
- **Moving averages** for trend analysis

### Clustering Analysis
- **K-means clustering** for pattern recognition
- **Distance-based** anomaly detection
- **Multi-dimensional** feature analysis

### Pattern Recognition
- **Time-based patterns** (hour, day, week)
- **Category-based analysis** for spending habits
- **Amount-based thresholds** with dynamic adjustment

## 📱 Offline Support

### Service Worker
- **Caching strategy** for static assets
- **Background sync** for offline actions
- **Push notifications** for important alerts

### Local Storage
- **IndexedDB** for complex data storage
- **LocalStorage** for user preferences
- **Conflict resolution** for data synchronization

## 🧪 Testing

```bash
# Run all tests
npm test

# Run tests in watch mode
npm run test:watch

# Run backend tests
cd server && npm test

# Run frontend tests
cd client && npm test
```

## 📊 Performance

### Backend Optimization
- **Database indexing** for fast queries
- **Connection pooling** for database efficiency
- **Response compression** with gzip
- **Caching headers** for static assets

### Frontend Optimization
- **Code splitting** for faster loading
- **Lazy loading** for components
- **Image optimization** and compression
- **Bundle size optimization**

## 🔧 Configuration

### Environment Variables
- `PORT` - Server port (default: 5000)
- `JWT_SECRET` - Secret for JWT tokens
- `ENCRYPTION_KEY` - 32-character encryption key
- `BCRYPT_ROUNDS` - Password hashing rounds
- `DB_PATH` - SQLite database path
- `RATE_LIMIT_WINDOW_MS` - Rate limiting window
- `RATE_LIMIT_MAX_REQUESTS` - Max requests per window
- `ANOMALY_THRESHOLD` - ML detection sensitivity

### Database Configuration
- **SQLite** for development and small deployments
- **PostgreSQL** support for production scaling
- **Database migrations** for schema updates
- **Backup and restore** utilities

## 🚀 Deployment

### Docker Deployment
```bash
# Build Docker image
docker build -t finance-manager .

# Run container
docker run -p 5000:5000 finance-manager
```

### Cloud Deployment
- **Heroku** - One-click deployment
- **AWS** - EC2 with RDS
- **DigitalOcean** - Droplet with managed database
- **Vercel** - Frontend deployment

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **React** team for the amazing framework
- **Node.js** community for the robust backend platform
- **SQLite** for the lightweight database
- **Recharts** for beautiful data visualizations
- **Tailwind CSS** for the utility-first styling

## 📞 Support

For support, email support@financemanager.com or join our Discord community.

---

**Built with ❤️ for secure and intelligent personal finance management**
