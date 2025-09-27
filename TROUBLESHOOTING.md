# Troubleshooting Guide

## Landing Page Not Loading

If the landing page is not loading, follow these steps:

### 1. Install Dependencies
Make sure all dependencies are installed:

```bash
# Install root dependencies
npm install

# Install client dependencies
cd client
npm install

# Install server dependencies (go back to root)
cd ..
npm install
```

### 2. Start Development Servers

**Option A: Use the provided scripts**
```bash
# Windows
start-dev.bat

# Linux/Mac
chmod +x start-dev.sh
./start-dev.sh
```

**Option B: Manual start**
```bash
# Terminal 1 - Backend
npm run server

# Terminal 2 - Frontend
cd client
npm start
```

### 3. Check URLs
- Frontend: http://localhost:3000
- Backend API: http://localhost:5000

### 4. Common Issues

#### Port Already in Use
If you get "port already in use" errors:
```bash
# Kill processes on ports 3000 and 5000
npx kill-port 3000 5000
```

#### Missing Dependencies
If you see module not found errors:
```bash
# Clear node_modules and reinstall
rm -rf node_modules client/node_modules
npm install
cd client && npm install
```

#### Backend Not Starting
If the backend fails to start:
1. Check if you have Node.js 16+ installed
2. Make sure port 5000 is available
3. Check the console for error messages

#### Frontend Not Loading
If the frontend shows a blank page:
1. Check browser console for errors
2. Make sure the backend is running on port 5000
3. Try hard refresh (Ctrl+F5 or Cmd+Shift+R)

### 5. Environment Setup

Create a `.env` file in the root directory:
```env
PORT=5000
JWT_SECRET=your-super-secret-jwt-key-here
ENCRYPTION_KEY=your-32-character-encryption-key
BCRYPT_ROUNDS=12
DB_PATH=./data/finance.db
RATE_LIMIT_WINDOW_MS=900000
RATE_LIMIT_MAX_REQUESTS=100
ANOMALY_THRESHOLD=2.5
ML_MODEL_UPDATE_INTERVAL=86400000
ALLOWED_ORIGINS=http://localhost:3000,https://yourdomain.com
```

### 6. Database Issues

If you encounter database errors:
1. Make sure the `data` directory exists
2. Check file permissions
3. Delete `data/finance.db` to reset the database

### 7. Still Having Issues?

1. Check the browser console for JavaScript errors
2. Check the terminal for server errors
3. Make sure all required ports are available
4. Try running with administrator/sudo privileges

### 8. Quick Reset

To completely reset the project:
```bash
# Stop all processes
npx kill-port 3000 5000

# Clean everything
rm -rf node_modules client/node_modules data

# Reinstall
npm install
cd client && npm install
cd ..

# Start fresh
npm run dev
```
