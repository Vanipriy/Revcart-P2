@echo off
echo Starting RevCart Infrastructure...

echo Starting Consul, MySQL, Redis, and MongoDB...
docker-compose up -d consul mysql redis mongodb

echo.
echo Infrastructure services started!
echo - Consul: http://localhost:8500
echo - MySQL: localhost:3306 (root/root)
echo - Redis: localhost:6379
echo - MongoDB: localhost:27017 (admin/admin)
echo.
echo Waiting for services to be ready...
timeout /t 30
echo Infrastructure is ready!