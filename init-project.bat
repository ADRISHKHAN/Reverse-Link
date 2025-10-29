@echo off
echo Initializing Payment Reliability Engine Project...

echo Installing backend dependencies...
cd backend
npm install
cd ..

echo Installing frontend dependencies...
cd frontend
npm install
cd ..

echo Installing AI service dependencies...
cd ai-service
pip install -r requirements.txt
cd ..

echo Project initialization complete!
echo.
echo To start the development servers:
echo 1. Open a terminal and run: cd backend ^&^& npm run dev
echo 2. Open another terminal and run: cd frontend ^&^& npm run dev
echo 3. Open another terminal and run: cd ai-service ^&^& python app.py
echo.
echo The web application will be available at http://localhost:3000
echo The API will be available at http://localhost:5000
echo The AI service will be available at http://localhost:8000
pause