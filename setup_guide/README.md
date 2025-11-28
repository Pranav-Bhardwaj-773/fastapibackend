# Full Stack Authentication App

A modern, full-stack authentication system built with **Next.js** (frontend) and **FastAPI** (backend), using **MongoDB** as the database. This project provides a complete authentication solution with beautiful UI and robust security features.

## 🚀 Features

### Frontend (Next.js)
- ✨ Beautiful, responsive UI with Tailwind CSS
- 🔐 Secure login and registration pages
- 📱 Mobile-friendly design
- 🎨 Modern gradient backgrounds and animations
- 🔄 Real-time form validation
- 🎯 Dashboard with user profile
- 🚪 Protected routes with authentication checks
- 💾 Local storage for JWT tokens

### Backend (FastAPI)
- ⚡ Fast and async API with FastAPI
- 🔒 JWT token-based authentication
- 🔐 Password hashing with bcrypt
- 📊 MongoDB database integration
- ✅ Email validation
- 🛡️ CORS enabled for frontend integration
- 📝 Automatic API documentation (Swagger/ReDoc)
- 🔍 Token verification endpoints

## 📁 Project Structure

```
FastApi/
├── backend/                 # FastAPI backend
│   ├── main.py             # FastAPI app entry point
│   ├── database.py         # MongoDB connection
│   ├── requirements.txt    # Python dependencies
│   ├── models/
│   │   └── user.py        # User models and schemas
│   ├── routes/
│   │   └── auth.py        # Authentication routes
│   └── utils/
│       └── security.py    # JWT and password utilities
│
└── frontend/               # Next.js frontend
    ├── app/
    │   ├── page.js        # Landing page
    │   ├── layout.js      # Root layout
    │   ├── login/
    │   │   └── page.js    # Login page
    │   ├── register/
    │   │   └── page.js    # Register page
    │   └── dashboard/
    │       └── page.js    # Dashboard page
    ├── components/
    │   ├── Input.js       # Reusable input component
    │   └── Button.js      # Reusable button component
    ├── lib/
    │   ├── api.js         # API integration
    │   └── auth.js        # Auth utilities
    └── package.json       # Node dependencies
```

## 🛠️ Setup & Installation

### Prerequisites
- Node.js 18+ and npm
- Python 3.8+
- MongoDB (local or Atlas)

### Backend Setup

1. **Navigate to backend directory:**
```bash
cd backend
```

2. **Create a virtual environment:**
```bash
python -m venv venv
```

3. **Activate virtual environment:**
- Windows:
  ```bash
  venv\Scripts\activate
  ```
- Mac/Linux:
  ```bash
  source venv/bin/activate
  ```

4. **Install dependencies:**
```bash
pip install -r requirements.txt
```

5. **Configure environment variables:**
Create a `.env` file in the backend directory:
```env
MONGODB_URL=mongodb://localhost:27017
DB_NAME=auth_db
SECRET_KEY=your-secret-key-change-this-in-production
```

6. **Start MongoDB:**
Make sure MongoDB is running on your system or use MongoDB Atlas.

7. **Run the backend server:**
```bash
python main.py
```

The backend will be available at `http://localhost:8000`

### Frontend Setup

1. **Navigate to frontend directory:**
```bash
cd frontend
```

2. **Install dependencies:**
```bash
npm install
```

3. **Configure environment variables:**
Create a `.env.local` file in the frontend directory:
```env
NEXT_PUBLIC_API_URL=http://localhost:8000
```

4. **Run the development server:**
```bash
npm run dev
```

The frontend will be available at `http://localhost:3000`

## 🎯 Usage

### 1. Visit the Landing Page
Open `http://localhost:3000` in your browser to see the beautiful landing page.

### 2. Register a New Account
- Click "Get Started" or navigate to `/register`
- Fill in your details:
  - Full Name
  - Email Address
  - Password (minimum 6 characters)
  - Confirm Password
- Click "Create Account"

### 3. Login
- Navigate to `/login`
- Enter your email and password
- Click "Sign In"
- You'll be redirected to the dashboard

### 4. Dashboard
- View your profile information
- See account statistics
- Access quick actions
- Logout when done

## 🔌 API Endpoints

### Authentication Endpoints

#### Register User
```http
POST /api/auth/register
Content-Type: application/json

{
  "email": "user@example.com",
  "full_name": "John Doe",
  "password": "securepassword123"
}
```

#### Login
```http
POST /api/auth/login
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "securepassword123"
}
```

Response:
```json
{
  "access_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "token_type": "bearer"
}
```

#### Get Current User
```http
GET /api/auth/me
Authorization: Bearer <your_token>
```

#### Verify Token
```http
POST /api/auth/verify
Authorization: Bearer <your_token>
```

## 📚 API Documentation

Once the backend is running, visit:
- **Swagger UI**: `http://localhost:8000/docs`
- **ReDoc**: `http://localhost:8000/redoc`

## 🎨 Tech Stack

### Frontend
- **Next.js 16** - React framework
- **Tailwind CSS 4** - Utility-first CSS
- **React 19** - UI library

### Backend
- **FastAPI** - Modern Python web framework
- **Motor** - Async MongoDB driver
- **Pydantic** - Data validation
- **Python-Jose** - JWT tokens
- **Passlib** - Password hashing
- **Uvicorn** - ASGI server

### Database
- **MongoDB** - NoSQL database

## 🔒 Security Features

- **Password Hashing**: Bcrypt algorithm with salt
- **JWT Tokens**: Secure token-based authentication
- **Email Validation**: Server-side email format validation
- **CORS Protection**: Configured for specific origins
- **Password Strength**: Minimum length requirements
- **Token Expiration**: 30-minute token validity

## 🚀 Deployment

### Backend (FastAPI)
- Deploy to Heroku, Railway, or Render
- Use environment variables for configuration
- Consider using Gunicorn for production

### Frontend (Next.js)
- Deploy to Vercel (recommended)
- Update `NEXT_PUBLIC_API_URL` to production backend URL
- Ensure environment variables are set

### Database (MongoDB)
- Use MongoDB Atlas for cloud database
- Update `MONGODB_URL` in backend `.env`

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📝 License

This project is open source and available under the MIT License.

## 👨‍💻 Author

Built with ❤️ as a modern authentication template for web applications.

## 🐛 Issues & Support

If you encounter any issues or have questions:
1. Check the API documentation at `/docs`
2. Verify MongoDB is running
3. Check environment variables are set correctly
4. Ensure both servers are running on correct ports

## 🎓 Learning Resources

- [FastAPI Documentation](https://fastapi.tiangolo.com/)
- [Next.js Documentation](https://nextjs.org/docs)
- [MongoDB Documentation](https://docs.mongodb.com/)
- [JWT Introduction](https://jwt.io/introduction)

---

**Happy Coding!** 🎉

