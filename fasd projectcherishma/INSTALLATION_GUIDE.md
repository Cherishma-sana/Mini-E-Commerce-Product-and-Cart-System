# 🚀 Complete Backend & Frontend Setup Guide

## ⚠️ First Time Setup - IMPORTANT!

### Step 1: Install Maven (One-Time)

Maven is required to build and run the Spring Boot backend.

#### Windows Installation:

1. **Download Maven**
   - Go to: https://maven.apache.org/download.cgi
   - Download "apache-maven-3.9.x-bin.zip"

2. **Extract Maven**
   - Extract to: `C:\maven` or similar location
   - Inside you'll see: `bin`, `lib`, `conf` folders

3. **Set Environment Variables**
   - Right-click "This PC" → Properties → Advanced System Settings
   - Click "Environment Variables"
   - Click "New" under System variables
   - Variable name: `MAVEN_HOME`
   - Variable value: `C:\maven` (or your path)
   - Click OK

4. **Add Maven to PATH**
   - In Environment Variables, find `Path` and click Edit
   - Click New and add: `%MAVEN_HOME%\bin`
   - Click OK on all windows

5. **Verify Installation**
   - Open Command Prompt (search: cmd)
   - Type: `mvn -version`
   - You should see Maven version info

#### Mac Installation:
```bash
# Using Homebrew
brew install maven

# Verify
mvn -version
```

#### Linux Installation (Ubuntu/Debian):
```bash
sudo apt-get install maven

# Verify
mvn -version
```

---

## Step 2: Install MySQL & Create Database

### Windows MySQL Setup:

1. **Download MySQL**
   - Go to: https://dev.mysql.com/downloads/mysql/
   - Download MySQL Server 8.0

2. **Install MySQL**
   - Run installer
   - Choose default options
   - Set password to: `root`
   - Configure MySQL as Windows Service (checked)
   - Finish installation

3. **Start MySQL Service**
   - Open Services (search: services)
   - Find "MySQL80" (or MySQL version)
   - Right-click → Start

4. **Create Database**
   - Open Command Prompt
   - Type: `mysql -u root -p`
   - Password: `root`
   - Copy-paste contents of: `Backend/src/main/resources/database.sql`
   - Press Enter

### Verify Database Creation:
```bash
mysql -u root -p root -e "USE ecommerce_db; SELECT COUNT(*) FROM products;"
# Should return: 10 (sample products)
```

---

## Step 3: Install Node.js (For Frontend)

1. **Download Node.js**
   - Go to: https://nodejs.org/
   - Download LTS version (16+)

2. **Install Node.js**
   - Run installer
   - Accept default options
   - This also installs npm

3. **Verify Installation**
   ```bash
   node -v
   npm -v
   # Both should show version numbers
   ```

---

## Step 4: Start Backend Server

### Method 1: Using Script (If Maven Installed)
```bash
cd "d:\fsad\fasd project"
FULL_START.bat
```

### Method 2: Manual Start

**Terminal 1 - Backend:**
```bash
cd "d:\fsad\fasd project\Backend"
mvn spring-boot:run
```

**Terminal 2 - Frontend:**
```bash
cd "d:\fsad\fasd project\Frontend"
npm install
npm run dev
```

**Expected Output:**

Backend Terminal:
```
Started EcommerceApplication in 4.234 seconds
```

Frontend Terminal:
```
  VITE v5.0.0  ready in 345 ms

  ➜  Local:   http://localhost:3000/
  ➜  press h to show help
```

---

## Step 5: Verify Everything Works

### Backend Check:
Open browser and go to: http://localhost:8080/api/products

Should see JSON response with 10 products.

### Frontend Check:
Open browser and go to: http://localhost:3000

Should see the E-Commerce Store homepage.

---

## ✅ Troubleshooting

### Issue: "mvn: command not found"
**Solution:**
1. Verify Maven is installed: `mvn -version`
2. If not, follow Maven installation steps above
3. Restart command prompt after setting environment variables

### Issue: "MySQL connection refused"
**Solution:**
```bash
# Start MySQL Service (Windows)
net start MySQL80

# Or verify MySQL is running
mysql -u root -p root -e "SELECT 1;"
```

### Issue: "Port 8080 already in use"
**Solution:**
```bash
# Kill process using port 8080
netstat -ano | findstr :8080
taskkill /PID <PID> /F
```

### Issue: "ENOENT: no such file or directory"
**Solution:**
```bash
cd Frontend
npm install
npm run dev
```

### Issue: "Cannot find module 'react'"
**Solution:**
```bash
cd Frontend
rm -r node_modules package-lock.json
npm install
npm run dev
```

---

## 🔧 Quick Commands Reference

```bash
# Check what's running
netstat -ano | findstr LISTEN

# Stop services (Windows)
netstat -ano | findstr :8080
taskkill /PID <PID> /F

# Stop services (Mac/Linux)
lsof -i :8080
kill <PID>

# Check MySQL
mysql -u root -p root -e "SHOW DATABASES;"

# Check database data
mysql -u root -p root ecommerce_db -e "SELECT * FROM products;"

# View Maven version
mvn -version

# View Java version
java -version

# View Node version
node -v && npm -v
```

---

## 📋 Startup Sequence

1. ✅ Ensure MySQL is running
2. ✅ Open Backend terminal: `cd Backend && mvn spring-boot:run`
3. ✅ Wait for "Started EcommerceApplication"
4. ✅ Open Frontend terminal: `cd Frontend && npm run dev`
5. ✅ Wait for "ready in XXX ms"
6. ✅ Open http://localhost:3000 in browser
7. ✅ Test by adding products to cart

---

## 🌐 Final URLs

| Service | URL |
|---------|-----|
| Frontend | http://localhost:3000 |
| Backend API | http://localhost:8080/api |
| MySQL | localhost:3306 |
| API Products | http://localhost:8080/api/products |
| API Cart | http://localhost:8080/api/cart |

---

## ✨ Everything Should Work Now!

### Frontend Features:
- ✅ Home page with products
- ✅ Product search
- ✅ Category filtering  
- ✅ Sort by price/name
- ✅ Add to cart
- ✅ View cart
- ✅ Responsive design

### Backend Features:
- ✅ Product API endpoints
- ✅ Cart API endpoints
- ✅ MySQL database
- ✅ Stock validation
- ✅ Error handling

---

## 📞 If Still Having Issues

1. **Restart Everything:**
   - Close all terminals
   - Restart MySQL service
   - Start fresh

2. **Rebuild Backend:**
   ```bash
   cd Backend
   mvn clean install
   mvn spring-boot:run
   ```

3. **Rebuild Frontend:**
   ```bash
   cd Frontend
   rm -r node_modules
   npm install
   npm run dev
   ```

4. **Check Port Conflicts:**
   ```bash
   netstat -ano | findstr :3000
   netstat -ano | findstr :8080
   ```

---

**Version:** 1.0.0
**Last Updated:** March 2024
