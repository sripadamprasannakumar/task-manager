# Use lightweight Python Alpine as the base image
FROM python:3.10-alpine

# Set the working directory
WORKDIR /app

# Install system dependencies
RUN apk add --no-cache \
    gcc \
    musl-dev \
    python3-dev \
    libc-dev \
    linux-headers

# Copy project files
COPY . .

# Install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Expose port for Gunicorn
EXPOSE 10000

# Run migrations & start the application
CMD ["sh", "-c", "python manage.py migrate && python manage.py collectstatic --noinput && gunicorn task_manager.wsgi:application --bind 0.0.0.0:10000"]
