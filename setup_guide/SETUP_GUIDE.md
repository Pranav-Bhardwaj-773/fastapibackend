# Quick Setup Guide

This guide will help you get the authentication app running in minutes.

## 🚀 Quick Start (Windows)

### Option 1: Automated Start (Recommended)
Simply double-click `start-all.bat` to start both backend and frontend automatically!

### Option 2: Manual Start

#### Terminal 1 - Backend:
```bash
cd backend
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
python main.py
```

#### Terminal 2 - Frontend:
```bash
cd frontend
npm install
npm run dev
```

## 🍎 Mac/Linux Users

### Backend:
```bash
cd backend
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
python main.py
```

### Frontend:
```bash
cd frontend
npm install
npm run dev
```

## 📋 Prerequisites Checklist

Before starting, make sure you have:

- [ ] **Python 3.8+** installed
  - Check: `python --version`
  - Download: https://www.python.org/downloads/

- [ ] **Node.js 18+** and npm installed
  - Check: `node --version` and `npm --version`
  - Download: https://nodejs.org/

- [ ] **MongoDB** running
  - Option A: Install locally from https://www.mongodb.com/try/download/community
  - Option B: Use MongoDB Atlas (cloud): https://www.mongodb.com/cloud/atlas

## 🔧 Configuration

### Backend Environment Variables
Create `backend/.env`:
```env
MONGODB_URL=mongodb://localhost:27017
DB_NAME=auth_db
SECRET_KEY=your-secret-key-change-this-in-production
```

For MongoDB Atlas, use:
```env
MONGODB_URL=mongodb+srv://username:password@cluster.mongodb.net/
DB_NAME=auth_db
SECRET_KEY=your-secret-key-change-this-in-production
```

### Frontend Environment Variables
Create `frontend/.env.local`:
```env
NEXT_PUBLIC_API_URL=http://localhost:8000
```

## 🎯 Testing the App

1. **Open Frontend**: http://localhost:3000
2. **Click "Get Started"** to register a new account
3. **Fill in your details**:
   - Full Name: John Doe
   - Email: john@example.com
   - Password: password123
4. **Register** and you'll be redirected to login
5. **Login** with your credentials
6. **View Dashboard** with your profile

## 📚 API Documentation

Once the backend is running, check out:
- **Swagger UI**: http://localhost:8000/docs
- **ReDoc**: http://localhost:8000/redoc

## ❗ Troubleshooting

### MongoDB Connection Issues
```
Error: Connection refused
```
**Solution**: Make sure MongoDB is running
```bash
# Windows (if installed as service)
net start MongoDB

# Mac
brew services start mongodb-community

# Linux
sudo systemctl start mongod
```

### Port Already in Use
```
Error: Port 8000 is already in use
```
**Solution**: 
- Kill the process using that port
- Or change the port in `backend/main.py` (line with `uvicorn.run`)

### Module Not Found
```
ModuleNotFoundError: No module named 'fastapi'
```
**Solution**: Make sure virtual environment is activated and dependencies are installed:
```bash
cd backend
venv\Scripts\activate  # Windows
pip install -r requirements.txt
```

### CORS Errors in Browser
**Solution**: Make sure backend is running and `NEXT_PUBLIC_API_URL` in frontend `.env.local` matches your backend URL.

## 🔐 Default Test Account

You can create a test account with:
- Email: test@example.com
- Password: test123456
- Name: Test User

## 📞 Need Help?

1. Check the main [README.md](README.md) for detailed documentation
2. Review the [backend README](backend/README.md)
3. Review the [frontend README](frontend/README.md)
4. Check API docs at http://localhost:8000/docs

## ✅ Success Checklist

- [ ] Backend running on http://localhost:8000
- [ ] Frontend running on http://localhost:3000
- [ ] MongoDB connected
- [ ] Can register a new user
- [ ] Can login with created user
- [ ] Can view dashboard
- [ ] Can logout

---

**Congratulations!** 🎉 Your authentication app is now running!

