# 🏆 SportHub - Full-Stack Sports Management Platform

## 🏫 Govt. Higher Secondary School Kheru Khel Pacca

A modern, real-time sports management system with role-based access control, built with React, Node.js, Express, MongoDB, and Socket.io.

**Developed by:** ABID MEHMOOD & Yasir Hameed  
**Year:** 2026  
**Institution:** Govt. Higher Secondary School Kheru Khel Pacca

## ✨ Features

### 👤 User System
- JWT-based authentication
- Role-based access (Admin, Team Leader, Player)
- User profiles with sports interests and skill levels
- Secure password hashing

### 🏆 Sports & Teams
- Multiple sports management
- Team creation and management
- Team member management
- Join requests and applications

### 📅 Tournaments
- Tournament creation and management
- Team registration with deadlines
- Automatic registration closure
- Real-time updates

### 🔔 Real-Time Features
- Live notifications via Socket.io
- Real-time team updates
- Instant application status updates

### 🎨 Modern UI/UX
- Fully responsive design (mobile, tablet, desktop, 4K)
- Dark/Light mode toggle
- Smooth animations and transitions
- Clean, modern interface with Tailwind CSS

## 🛠️ Tech Stack

### Frontend
- React.js 18
- React Router v6
- Tailwind CSS
- Axios
- Socket.io Client
- React Icons
- React Toastify

### Backend
- Node.js
- Express.js
- MongoDB with Mongoose
- JWT Authentication
- Socket.io
- bcryptjs

## 📦 Installation

### Prerequisites
- Node.js (v14 or higher)
- MongoDB (local or Atlas)
- npm or yarn

### Backend Setup

1. Navigate to backend folder:
```bash
cd backend
```

2. Install dependencies:
```bash
npm install
```

3. Create `.env` file:
```bash
cp .env.example .env
```

4. Update `.env` with your configuration:
```env
PORT=5000
MONGODB_URI=mongodb://localhost:27017/sports_management
JWT_SECRET=your_super_secret_jwt_key_change_this
NODE_ENV=development
```

5. Start the backend server:
```bash
npm run dev
```

Backend will run on `http://localhost:5000`

### Frontend Setup

1. Navigate to frontend folder:
```bash
cd frontend
```

2. Install dependencies:
```bash
npm install
```

3. Create `.env` file:
```bash
cp .env.example .env
```

4. Update `.env`:
```env
REACT_APP_API_URL=http://localhost:5000
```

5. Start the frontend:
```bash
npm start
```

Frontend will run on `http://localhost:3000`

## 🚀 Deployment Guide (FREE)

### 1. MongoDB Atlas Setup (Database)

1. Go to [MongoDB Atlas](https://www.mongodb.com/cloud/atlas)
2. Create a free account
3. Click "Build a Database" → Choose "FREE" tier
4. Select a cloud provider and region
5. Click "Create Cluster"
6. Create a database user:
   - Click "Database Access" → "Add New Database User"
   - Choose "Password" authentication
   - Set username and password (save these!)
7. Whitelist IP addresses:
   - Click "Network Access" → "Add IP Address"
   - Click "Allow Access from Anywhere" (0.0.0.0/0)
8. Get connection string:
   - Click "Database" → "Connect" → "Connect your application"
   - Copy the connection string
   - Replace `<password>` with your database user password
   - Example: `mongodb+srv://username:password@cluster0.xxxxx.mongodb.net/sports_management`

### 2. Backend Deployment (Render)

1. Go to [Render](https://render.com)
2. Sign up with GitHub
3. Click "New +" → "Web Service"
4. Connect your GitHub repository
5. Configure:
   - **Name**: sports-management-backend
   - **Environment**: Node
   - **Build Command**: `cd backend && npm install`
   - **Start Command**: `cd backend && npm start`
   - **Plan**: Free
6. Add Environment Variables:
   - `MONGODB_URI`: Your MongoDB Atlas connection string
   - `JWT_SECRET`: A random secure string (generate one)
   - `NODE_ENV`: production
   - `PORT`: 5000
7. Click "Create Web Service"
8. Wait for deployment (5-10 minutes)
9. Copy your backend URL (e.g., `https://your-app.onrender.com`)

**Note**: Render free tier spins down after inactivity. First request may take 30-60 seconds.

### 3. Frontend Deployment (Vercel)

1. Go to [Vercel](https://vercel.com)
2. Sign up with GitHub
3. Click "Add New" → "Project"
4. Import your GitHub repository
5. Configure:
   - **Framework Preset**: Create React App
   - **Root Directory**: frontend
   - **Build Command**: `npm run build`
   - **Output Directory**: build
6. Add Environment Variable:
   - `REACT_APP_API_URL`: Your Render backend URL (from step 2.9)
7. Click "Deploy"
8. Wait for deployment (2-5 minutes)
9. Your app is live! 🎉

### Alternative: Netlify (Frontend)

1. Go to [Netlify](https://netlify.com)
2. Sign up with GitHub
3. Click "Add new site" → "Import an existing project"
4. Connect GitHub and select repository
5. Configure:
   - **Base directory**: frontend
   - **Build command**: `npm run build`
   - **Publish directory**: frontend/build
6. Add Environment Variable:
   - `REACT_APP_API_URL`: Your backend URL
7. Click "Deploy"

### Alternative: Railway (Backend)

1. Go to [Railway](https://railway.app)
2. Sign up with GitHub
3. Click "New Project" → "Deploy from GitHub repo"
4. Select your repository
5. Add environment variables (same as Render)
6. Railway will auto-detect and deploy

## 🔐 Default Admin Account

After deployment, create an admin account by registering with role selection or directly in MongoDB:

```javascript
{
  "name": "Admin",
  "email": "admin@sporthub.com",
  "password": "admin123", // Will be hashed
  "role": "admin"
}
```

## 📱 Usage

### For Players:
1. Register as a Player
2. Browse teams and sports
3. Apply to join teams
4. View tournaments
5. Track applications

### For Team Leaders:
1. Register as Team Leader
2. Create teams
3. Manage team members
4. Accept/reject join requests
5. Register teams for tournaments

### For Admins:
1. Create and manage sports
2. Create tournaments
3. Manage all teams
4. Full system access

## 🎯 API Endpoints

### Authentication
- `POST /api/auth/register` - Register user
- `POST /api/auth/login` - Login user
- `GET /api/auth/profile` - Get user profile
- `PUT /api/auth/profile` - Update profile

### Sports
- `GET /api/sports` - Get all sports
- `POST /api/sports` - Create sport (Admin)
- `PUT /api/sports/:id` - Update sport (Admin)
- `DELETE /api/sports/:id` - Delete sport (Admin)

### Teams
- `GET /api/teams` - Get all teams
- `POST /api/teams` - Create team
- `GET /api/teams/:id` - Get team details
- `PUT /api/teams/:id` - Update team
- `DELETE /api/teams/:id` - Delete team
- `DELETE /api/teams/:id/members/:memberId` - Remove member

### Tournaments
- `GET /api/tournaments` - Get all tournaments
- `POST /api/tournaments` - Create tournament (Admin)
- `GET /api/tournaments/:id` - Get tournament details
- `PUT /api/tournaments/:id` - Update tournament (Admin)
- `DELETE /api/tournaments/:id` - Delete tournament (Admin)
- `POST /api/tournaments/:id/register` - Register team

### Applications
- `GET /api/applications` - Get applications
- `POST /api/applications` - Create application
- `PUT /api/applications/:id` - Update application status

### Notifications
- `GET /api/notifications` - Get notifications
- `PUT /api/notifications/:id/read` - Mark as read
- `PUT /api/notifications/read-all` - Mark all as read

## 🐛 Troubleshooting

### Backend won't start
- Check MongoDB connection string
- Ensure MongoDB is running
- Verify all environment variables are set

### Frontend can't connect to backend
- Check `REACT_APP_API_URL` in frontend `.env`
- Ensure backend is running
- Check CORS settings

### Deployment issues
- Verify environment variables on hosting platform
- Check build logs for errors
- Ensure MongoDB Atlas IP whitelist includes 0.0.0.0/0

## 📄 License

MIT License - feel free to use this project for learning or commercial purposes.

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📧 Support

For issues or questions, please open an issue on GitHub.

---

## 👨‍💻 Developers

**ABID MEHMOOD** - Lead Developer  
**Yasir Hameed** - Co-Developer

## 🏫 Institution

**Govt. Higher Secondary School Kheru Khel Pacca**  
Year: 2026

---

Built with ❤️ using React, Node.js, Express, MongoDB, and Socket.io
