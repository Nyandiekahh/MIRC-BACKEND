#!/usr/bin/env bash
# build.sh - Render build script

set -o errexit  # exit on error

echo "🔧 Starting build process..."

# Install Python dependencies
echo "📦 Installing Python dependencies..."
pip install --upgrade pip
pip install -r requirements.txt

# Collect static files
echo "📁 Collecting static files..."
python manage.py collectstatic --noinput

# Run database migrations
echo "🗄️ Running database migrations..."
python manage.py migrate

# Create superuser if it doesn't exist
echo "👤 Creating superuser..."
python manage.py shell << EOF
from django.contrib.auth import get_user_model
User = get_user_model()

if not User.objects.filter(username='admin').exists():
    User.objects.create_superuser(
        username='admin',
        email='admin@ca.go.ke',
        password='admin123',
        employee_id='CA001',
        department='IT Administration',
        is_inspector=True
    )
    print("✅ Superuser created: admin/admin123")
else:
    print("ℹ️ Superuser already exists")
EOF

echo "✅ Build complete!"