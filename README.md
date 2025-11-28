# Authentication API - FastAPI Backend

A robust authentication API built with FastAPI and MongoDB.

## Features

- User registration with email validation
- Secure login with JWT tokens
- Password hashing with bcrypt
- Token verification
- MongoDB database integration
- CORS enabled for frontend integration

## Setup

1. **Install dependencies:**
```bash
pip install -r requirements.txt
```

2. **Configure environment variables:**
```bash
cp .env.example .env
# Edit .env with your MongoDB URL and secret key
```

3. **Run MongoDB:**
Make sure MongoDB is running on your machine or use MongoDB Atlas.

4. **Start the server:**
```bash
python main.py
```

Or with uvicorn:
```bash
uvicorn main:app --reload
```

The API will be available at `http://localhost:8000`

## API Endpoints

### Health Check
- `GET /` - Root endpoint
- `GET /health` - Health check

### Authentication
- `POST /api/auth/register` - Register a new user
- `POST /api/auth/login` - Login and get JWT token
- `GET /api/auth/me` - Get current user info (requires auth)
- `POST /api/auth/verify` - Verify token (requires auth)

## API Documentation

Once the server is running, visit:
- Swagger UI: `http://localhost:8000/docs`
- ReDoc: `http://localhost:8000/redoc`

## Example Usage

### Register
```bash
curl -X POST "http://localhost:8000/api/auth/register" \
  -H "Content-Type: application/json" \
  -d '{
    "email": "user@example.com",
    "full_name": "John Doe",
    "password": "strongpassword123"
  }'
```

### Login
```bash
curl -X POST "http://localhost:8000/api/auth/login" \
  -H "Content-Type: application/json" \
  -d '{
    "email": "user@example.com",
    "password": "strongpassword123"
  }'
```

## Project Structure

```
backend/
├── main.py              # FastAPI app and configuration
├── database.py          # MongoDB connection
├── requirements.txt     # Python dependencies
├── .env                 # Environment variables
├── models/
│   └── user.py         # User models and schemas
├── routes/
│   └── auth.py         # Authentication routes
└── utils/
    └── security.py     # Security utilities (JWT, hashing)
```

