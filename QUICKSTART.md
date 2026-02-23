# ⚡ Quick Start Guide

## Prerequisites
- Node.js (v14+)
- MongoDB (local or Atlas)
- Git

## 🚀 Get Started in 5 Minutes

### 1. Clone & Install

```bash
# Clone the repository
git clone <your-repo-url>
cd Sport_NEW

# Install backend dependencies
cd backend
npm install

# Install frontend dependencies
cd ../frontend
npm install
```

### 2. Setup Environment Variables

**Backend** (`backend/.env`):
```env
PORT=5000
MONGODB_URI=mongodb://localhost:27017/sports_management
JWT_SECRET=your_random_secret_key_here
NODE_ENV=development
```

**Frontend** (`frontend/.env`):
```env
REACT_APP_API_URL=http://localhost:5000
```

### 3. Start MongoDB

**Option A - Local MongoDB:**
```bash
mongod
```

**Option B - MongoDB Atlas:**
- Use your Atlas connection string in `MONGODB_URI`

### 4. Run the Application

**Terminal 1 - Backend:**
```bash
cd backend
npm run dev
```
Backend runs on: http://localhost:5000

**Terminal 2 - Frontend:**
```bash
cd frontend
npm start
```
Frontend runs on: http://localhost:3000

### 5. Create Your First Account

1. Open http://localhost:3000
2. Click "Register"
3. Fill in your details
4. Choose role (Player/Team Leader)
5. Start exploring!

## 📝 Test the Features

### As a Player:
1. Browse Sports
2. View Teams
3. Apply to join a team
4. View Tournaments

### As a Team Leader:
1. Create a Team
2. Manage team members
3. Accept/reject applications
4. Register for tournaments

### As an Admin:
1. Create Sports
2. Create Tournaments
3. Manage all teams
4. Full system access

## 🎯 Create Admin Account

**Method 1 - During Registration:**
- Register normally, then manually change role in MongoDB

**Method 2 - MongoDB Direct:**
```javascript
// In MongoDB shell or Compass
db.users.updateOne(
  { email: "your@email.com" },
  { $set: { role: "admin" } }
)
```

## 🔧 Common Commands

```bash
# Backend
npm run dev          # Start with nodemon (auto-reload)
npm start           # Start production mode

# Frontend
npm start           # Start development server
npm run build       # Build for production
npm test            # Run tests
```

## 📦 Project Structure

```
Sport_NEW/
├── backend/
│   ├── config/         # Database configuration
│   ├── controllers/    # Route controllers
│   ├── models/         # MongoDB models
│   ├── routes/         # API routes
│   ├── middleware/     # Auth middleware
│   ├── utils/          # Helper functions
│   └── server.js       # Entry point
│
├── frontend/
│   ├── public/         # Static files
│   └── src/
│       ├── components/ # React components
│       ├── pages/      # Page components
│       ├── context/    # Context providers
│       ├── utils/      # Utilities
│       └── styles/     # CSS files
│
├── README.md           # Main documentation
├── DEPLOYMENT.md       # Deployment guide
└── QUICKSTART.md       # This file
```

## 🐛 Troubleshooting

### Backend won't start
```bash
# Check if MongoDB is running
mongosh

# Check if port 5000 is available
netstat -ano | findstr :5000  # Windows
lsof -i :5000                 # Mac/Linux
```

### Frontend can't connect
- Verify backend is running on port 5000
- Check `REACT_APP_API_URL` in frontend/.env
- Clear browser cache

### MongoDB connection error
- Ensure MongoDB is running
- Check connection string in backend/.env
- For Atlas: verify IP whitelist

## 🎨 Customize

### Change Colors
Edit `frontend/tailwind.config.js`:
```javascript
colors: {
  primary: '#3b82f6',    // Change this
  secondary: '#8b5cf6',  // And this
}
```

### Add New Sport
1. Login as admin
2. Go to Sports → Add Sport
3. Fill in details
4. Save

### Modify User Roles
Edit `backend/models/User.js`:
```javascript
role: { 
  type: String, 
  enum: ['admin', 'leader', 'player', 'coach'], // Add new roles
  default: 'player' 
}
```

## 📚 Learn More

- [Full Documentation](README.md)
- [Deployment Guide](DEPLOYMENT.md)
- [API Documentation](#) (coming soon)

## 🆘 Need Help?

- Check the [README.md](README.md) for detailed info
- Review [DEPLOYMENT.md](DEPLOYMENT.md) for deployment
- Open an issue on GitHub

---

**Happy Coding! 🚀**
