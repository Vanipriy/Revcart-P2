@echo off
echo Restarting RevCart Services with proper order...

REM Stop all Java processes
echo Stopping existing services...
taskkill /f /im java.exe 2>nul

REM Set environment variables
set MAIL_USERNAME=test@gmail.com
set MAIL_PASSWORD=test-password
set GOOGLE_CLIENT_ID=test-client-id
set GOOGLE_CLIENT_SECRET=test-client-secret

echo.
echo Ensuring infrastructure is running...
docker-compose up -d consul mysql redis mongodb

echo.
echo Waiting for infrastructure to be ready...
timeout /t 20

echo.
echo Starting core services first...

REM Start Auth Service (needed by others)
echo Starting Auth Service...
start "Auth Service" cmd /c "cd microservices\auth-service && mvn spring-boot:run"
timeout /t 15

REM Start User Service (needed by notification service)
echo Starting User Service...
start "User Service" cmd /c "cd microservices\user-service && mvn spring-boot:run"
timeout /t 10

echo.
echo Starting business services...

REM Start Product Service
echo Starting Product Service...
start "Product Service" cmd /c "cd microservices\product-service && mvn spring-boot:run"
timeout /t 8

REM Start Cart Service
echo Starting Cart Service...
start "Cart Service" cmd /c "cd microservices\cart-service && mvn spring-boot:run"
timeout /t 8

REM Start Order Service
echo Starting Order Service...
start "Order Service" cmd /c "cd microservices\order-service && mvn spring-boot:run"
timeout /t 8

REM Start Payment Service
echo Starting Payment Service...
start "Payment Service" cmd /c "cd microservices\payment-service && mvn spring-boot:run"
timeout /t 8

REM Start Notification Service
echo Starting Notification Service...
start "Notification Service" cmd /c "cd microservices\notification-service && mvn spring-boot:run"
timeout /t 8

REM Start Delivery Service
echo Starting Delivery Service...
start "Delivery Service" cmd /c "cd microservices\delivery-service && mvn spring-boot:run"
timeout /t 8

REM Start Analytics Service
echo Starting Analytics Service...
start "Analytics Service" cmd /c "cd microservices\analytics-service && mvn spring-boot:run"
timeout /t 8

REM Start Admin Service
echo Starting Admin Service...
start "Admin Service" cmd /c "cd microservices\admin-service && mvn spring-boot:run"
timeout /t 10

REM Start API Gateway last
echo Starting API Gateway...
start "API Gateway" cmd /c "cd microservices\api-gateway && mvn spring-boot:run"

echo.
echo All services are starting...
echo Check Consul UI at: http://localhost:8500
echo API Gateway will be at: http://localhost:8080
echo.
echo Wait 2-3 minutes for all services to register with Consul
pause