@echo off
REM Run database migrations inside Docker container

echo Building test container...
docker-compose build test

echo Running migrations...
docker-compose run --rm test npm run db:migrate

echo.
echo Migrations completed!
