# Strata Payment API

A Django-based payment API integrated with PostgreSQL. Follow the steps below to set up the project locally.

---

## Prerequisites
- Docker and Docker Compose
- `database_export.sql` file (request from your team)

---

## Setup

### 1. Start the Project
```bash
docker-compose -f docker-compose.local.yml up --build
```

---

### 2. Import Database

#### Copy SQL file to Docker container:
```bash
docker cp ~/Desktop/database_export.sql stratr_payments-db-1:/database_export.sql
```

#### Connect to PostgreSQL container:
```bash
docker exec -it stratr_payments-db-1 /bin/bash
```

#### Import the SQL file:
```bash
psql -U postgres -d stratr -f /database_export.sql
```

---

### 3. Handle Django Migrations
**If tables already exist** (after SQL import):

#### Option 1: Using Docker CLI
```bash
# Generate migration files
docker exec -it stratr_payments-web-1 python manage.py makemigrations

# Apply remaining migrations
docker exec -it stratr_payments-web-1 python manage.py migrate --fake users 0001_initial
docker exec -it stratr_payments-web-1 python manage.py migrate --fake payment 0001_initial
docker exec -it stratr_payments-web-1 python manage.py migrate
```

#### Option 2: Using Docker Desktop GUI
1. Right-click `stratr_payments-web-1` container > **Open in Terminal**  
2. Run commands directly in the container shell:
```bash
python manage.py makemigrations
python manage.py migrate --fake users 0001_initial
python manage.py migrate --fake payment 0001_initial
python manage.py migrate
```

---

## Access Django Admin
1. **Via Docker Desktop**:  
   - Open `stratr_payments-web-1` terminal
   - Run:
     ```bash
     python manage.py createsuperuser
     ```
2. **Via CLI**:
   ```bash
   docker exec -it stratr_payments-web-1 python manage.py createsuperuser
   ```

---

## Troubleshooting

### Migration Errors
If using Docker Desktop GUI:
1. Ensure you're in the `stratr_payments-web-1` container terminal
2. Verify migrations exist with:
   ```bash
   ls */migrations/*.py
   ```

---
