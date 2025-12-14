@echo off
echo Starting RevCart Microservices...

REM Set environment variables
set MAIL_USERNAME=test@gmail.com
set MAIL_PASSWORD=test-password
set GOOGLE_CLIENT_ID=test-client-id
set GOOGLE_CLIENT_SECRET=test-client-secret

echo.
echo Starting infrastructure services with Docker...
docker-compose up -d consul mysql redis mongodb

echo.
echo Waiting for infrastructure to be ready...
timeout /t 30

echo.
echo Starting microservices...

REM Start Auth Service
echo Starting Auth Service on port 8081...
start "Auth Service" cmd /c "cd microservices\auth-service && mvn spring-boot:run"
timeout /t 10

REM Start User Service
echo Starting User Service on port 8082...
start "User Service" cmd /c "cd microservices\user-service && mvn spring-boot:run"
timeout /t 5

REM Start Product Service
echo Starting Product Service on port 8083...
start "Product Service" cmd /c "cd microservices\product-service && mvn spring-boot:run"
timeout /t 5

REM Start Cart Service
echo Starting Cart Service on port 8084...
start "Cart Service" cmd /c "cd microservices\cart-service && mvn spring-boot:run"
timeout /t 5

REM Start Order Service
echo Starting Order Service on port 8085...
start "Order Service" cmd /c "cd microservices\order-service && mvn spring-boot:run"
timeout /t 5

REM Start Payment Service
echo Starting Payment Service on port 8086...
start "Payment Service" cmd /c "cd microservices\payment-service && mvn spring-boot:run"
timeout /t 5

REM Start Notification Service
echo Starting Notification Service on port 8087...
start "Notification Service" cmd /c "cd microservices\notification-service && mvn spring-boot:run"
timeout /t 5

REM Start Delivery Service
echo Starting Delivery Service on port 8088...
start "Delivery Service" cmd /c "cd microservices\delivery-service && mvn spring-boot:run"
timeout /t 5

REM Start Analytics Service
echo Starting Analytics Service on port 8089...
start "Analytics Service" cmd /c "cd microservices\analytics-service && mvn spring-boot:run"
timeout /t 5

REM Start Admin Service
echo Starting Admin Service on port 8090...
start "Admin Service" cmd /c "cd microservices\admin-service && mvn spring-boot:run"
timeout /t 10

REM Start API Gateway
echo Starting API Gateway on port 8080...
start "API Gateway" cmd /c "cd microservices\api-gateway && mvn spring-boot:run"
timeout /t 10

echo.
echo Starting Angular Frontend...
start "Angular Frontend" cmd /c "cd revcart-frontend && npm start"

echo.
echo All services are starting up...
echo.
echo Service URLs:
echo - Frontend: http://localhost:4200
echo - API Gateway: http://localhost:8080
echo - Auth Service: http://localhost:8081
echo - User Service: http://localhost:8082
echo - Product Service: http://localhost:8083
echo - Cart Service: http://localhost:8084
echo - Order Service: http://localhost:8085
echo - Payment Service: http://localhost:8086
echo - Notification Service: http://localhost:8087
echo - Delivery Service: http://localhost:8088
echo - Analytics Service: http://localhost:8089
echo - Admin Service: http://localhost:8090
echo - Consul UI: http://localhost:8500
echo.
echo Wait for all services to fully start (about 2-3 minutes)
echo Then access the application at: http://localhost:4200
pause