# 🚀 Getting Started - SportHub

## Welcome! Let's Get Your Sports Platform Running

This guide will help you get SportHub up and running in just a few minutes.

---

## 📋 Prerequisites Check

Before starting, make sure you have:

- [ ] **Node.js** (v14 or higher) - [Download](https://nodejs.org/)
- [ ] **MongoDB** - Choose one:
  - [ ] Local MongoDB - [Download](https://www.mongodb.com/try/download/community)
  - [ ] MongoDB Atlas (Free Cloud) - [Sign Up](https://www.mongodb.com/cloud/atlas)
- [ ] **Git** (optional) - [Download](https://git-scm.com/)
- [ ] **Code Editor** (VS Code recommended) - [Download](https://code.visualstudio.com/)

---

## 🎯 Quick Start (Windows)

### Option 1: Automated Setup (Easiest)

1. **Open Command Prompt** in the project folder
2. **Run the installer:**
   ```cmd
   install.bat
   ```
3. **Wait for installation** (2-5 minutes)
4. **Update environment variables** (see below)
5. **Start the servers:**
   ```cmd
   start-dev.bat
   ```

### Option 2: Manual Setup

#### Step 1: Install Backend
```cmd
cd backend
npm install
```

#### Step 2: Install Frontend
```cmd
cd ../frontend
npm install
```

#### Step 3: Configure Environment
Create `.env` files (see Configuration section below)

#### Step 4: Start Servers

**Terminal 1 - Backend:**
```cmd
cd backend
npm run dev
```

**Terminal 2 - Frontend:**
```cmd
cd frontend
npm start
```

---

## ⚙️ Configuration

### Backend Configuration (`backend/.env`)

```env
# Server Port
PORT=5000

# Database Connection
# Option A: Local MongoDB
MONGODB_URI=mongodb://localhost:27017/sports_management

# Option B: MongoDB Atlas (Recommended for deployment)
# MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/sports_management

# Security
JWT_SECRET=your_super_secret_random_string_here_change_this

# Environment
NODE_ENV=development
```

**🔐 Generate JWT Secret:**
- Visit: https://randomkeygen.com/
- Copy a "CodeIgniter Encryption Key"
- Or use any random 32+ character string

### Frontend Configuration (`frontend/.env`)

```env
# Backend API URL
REACT_APP_API_URL=http://localhost:5000
```

**Note:** No trailing slash!

---

## 🗄️ Database Setup

### Option A: Local MongoDB

1. **Install MongoDB Community Edition**
2. **Start MongoDB:**
   ```cmd
   mongod
   ```
3. **Verify it's running:**
   ```cmd
   mongosh
   ```
4. **Use local connection string in backend/.env:**
   ```env
   MONGODB_URI=mongodb://localhost:27017/sports_management
   ```

### Option B: MongoDB Atlas (Cloud - Recommended)

1. **Create Account:** https://www.mongodb.com/cloud/atlas
2. **Create Free Cluster:**
   - Click "Build a Database"
   - Choose "FREE" tier
   - Select region closest to you
3. **Create Database User:**
   - Database Access → Add New User
   - Username: `sporthub_admin`
   - Password: (auto-generate and save)
4. **Whitelist IP:**
   - Network Access → Add IP Address
   - Allow Access from Anywhere (0.0.0.0/0)
5. **Get Connection String:**
   - Database → Connect → Connect your application
   - Copy connection string
   - Replace `<password>` with your password
   - Add database name: `/sports_management`
6. **Update backend/.env:**
   ```env
   MONGODB_URI=mongodb+srv://sporthub_admin:YOUR_PASSWORD@cluster0.xxxxx.mongodb.net/sports_management
   ```

---

## 🎮 First Run

### 1. Start the Application

**Using Scripts (Windows):**
```cmd
start-dev.bat
```

**Manual Start:**

Terminal 1:
```cmd
cd backend
npm run dev
```

Terminal 2:
```cmd
cd frontend
npm start
```

### 2. Access the Application

- **Frontend:** http://localhost:3000
- **Backend API:** http://localhost:5000

### 3. Create Your First Account

1. Open http://localhost:3000
2. Click **"Register"**
3. Fill in your details:
   - Name: Your Name
   - Email: your@email.com
   - Password: (secure password)
   - Role: **Player** or **Team Leader**
   - Age: (optional)
   - Gender: (optional)
4. Click **"Register"**
5. You'll be redirected to the Dashboard!

### 4. Explore the Platform

**As a Player:**
- Browse Sports
- View Teams
- Apply to join teams
- View Tournaments

**As a Team Leader:**
- Create Teams
- Manage Members
- Accept/Reject Applications
- Register for Tournaments

---

## 👑 Create Admin Account

### Method 1: During Registration
1. Register normally as a Player
2. Open MongoDB (Compass or Atlas)
3. Find your user in `users` collection
4. Change `role: "player"` to `role: "admin"`
5. Refresh the app

### Method 2: MongoDB Shell
```javascript
// Connect to MongoDB
mongosh

// Switch to database
use sports_management

// Update user role
db.users.updateOne(
  { email: "your@email.com" },
  { $set: { role: "admin" } }
)
```

### Method 3: MongoDB Compass (GUI)
1. Open MongoDB Compass
2. Connect to your database
3. Navigate to `sports_management` → `users`
4. Find your user document
5. Edit: Change `role` to `"admin"`
6. Save

---

## 🎨 Test All Features

### As Admin:
1. **Create Sports:**
   - Dashboard → Create Sport
   - Add: Cricket, Football, Basketball
2. **Create Tournament:**
   - Dashboard → Create Tournament
   - Set date, location, deadline
3. **Manage Everything:**
   - View all teams
   - Manage all sports
   - Full access

### As Team Leader:
1. **Create Team:**
   - Dashboard → Create Team
   - Choose sport, add details
2. **Manage Applications:**
   - View join requests
   - Accept/Reject members
3. **Register for Tournament:**
   - Browse tournaments
   - Register your team

### As Player:
1. **Browse Teams:**
   - View all teams
   - See team details
2. **Apply to Join:**
   - Click "Apply" on any team
   - Wait for approval
3. **View Tournaments:**
   - Browse upcoming events
   - Check registration status

---

## 🎯 Common Tasks

### Add Sample Sports (As Admin)

1. Login as admin
2. Go to Sports → Add Sport
3. Add these sports:

**Cricket:**
- Name: Cricket
- Description: Bat and ball game
- Min Players: 11
- Max Players: 15
- Icon: 🏏

**Football:**
- Name: Football
- Description: The beautiful game
- Min Players: 11
- Max Players: 18
- Icon: ⚽

**Basketball:**
- Name: Basketball
- Description: Hoop shooting sport
- Min Players: 5
- Max Players: 12
- Icon: 🏀

### Create Your First Team

1. Login as Team Leader
2. Dashboard → Create Team
3. Fill in:
   - Team Name: "Thunder Strikers"
   - Sport: Cricket
   - Description: "Competitive cricket team"
   - Max Members: 15
4. Click Create

### Create a Tournament

1. Login as Admin
2. Dashboard → Create Tournament
3. Fill in:
   - Name: "Summer Championship 2024"
   - Sport: Cricket
   - Start Date: (future date)
   - Location: "City Stadium"
   - Registration Deadline: (before start date)
   - Max Teams: 16
4. Click Create

---

## 🔧 Troubleshooting

### Backend Won't Start

**Error: "Cannot connect to MongoDB"**
```
Solution:
1. Check if MongoDB is running (mongod)
2. Verify MONGODB_URI in backend/.env
3. For Atlas: Check IP whitelist
```

**Error: "Port 5000 already in use"**
```
Solution:
1. Change PORT in backend/.env to 5001
2. Update REACT_APP_API_URL in frontend/.env
3. Restart both servers
```

### Frontend Won't Start

**Error: "npm not found"**
```
Solution:
1. Install Node.js from nodejs.org
2. Restart terminal
3. Run: npm --version (to verify)
```

**Error: "Cannot connect to backend"**
```
Solution:
1. Verify backend is running on port 5000
2. Check REACT_APP_API_URL in frontend/.env
3. Ensure no trailing slash in URL
```

### Login/Register Not Working

**Error: "Invalid credentials" or "User already exists"**
```
Solution:
1. Check MongoDB connection
2. Verify user in database
3. Clear browser cache
4. Try different email
```

---

## 📱 Test Responsive Design

### Desktop View
- Open http://localhost:3000
- Resize browser window
- Test all features

### Mobile View
1. Open Chrome DevTools (F12)
2. Click device toolbar icon
3. Select "iPhone 12 Pro"
4. Test navigation and features

### Tablet View
1. Open DevTools
2. Select "iPad"
3. Test layout

### 4K View
1. Set browser to full screen on 4K monitor
2. Verify layout scales properly

---

## 🌙 Test Dark Mode

1. Click moon icon in navbar
2. Verify all pages switch to dark theme
3. Refresh page (theme should persist)
4. Click sun icon to switch back

---

## 🎉 You're All Set!

### What You've Accomplished:
✅ Installed all dependencies
✅ Configured environment variables
✅ Started backend and frontend
✅ Created user accounts
✅ Tested core features
✅ Explored the platform

### Next Steps:
1. **Customize:** Change colors, add features
2. **Deploy:** Follow DEPLOYMENT.md
3. **Share:** Invite friends to test
4. **Extend:** Add more features

---

## 📚 Additional Resources

- **Full Documentation:** [README.md](README.md)
- **Deployment Guide:** [DEPLOYMENT.md](DEPLOYMENT.md)
- **Quick Reference:** [QUICKSTART.md](QUICKSTART.md)
- **Features List:** [FEATURES.md](FEATURES.md)
- **Project Summary:** [PROJECT_SUMMARY.md](PROJECT_SUMMARY.md)

---

## 🆘 Need Help?

### Check These First:
1. README.md - Complete documentation
2. DEPLOYMENT.md - Deployment issues
3. QUICKSTART.md - Setup problems

### Still Stuck?
- Check MongoDB connection
- Verify environment variables
- Review error messages in terminal
- Clear browser cache
- Restart servers

---

## 🚀 Ready to Deploy?

Once everything works locally, follow **DEPLOYMENT.md** for:
- MongoDB Atlas setup
- Render backend deployment
- Vercel frontend deployment
- Free hosting for everything!

---

**Happy Building! 🎊**

Your sports management platform is ready to go live!
