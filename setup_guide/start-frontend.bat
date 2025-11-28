@echo off
echo Starting Next.js Frontend...
echo.

cd frontend

if not exist "node_modules" (
    echo Installing dependencies...
    npm install
)

echo.
echo Starting development server on http://localhost:3000
echo.

npm run dev

