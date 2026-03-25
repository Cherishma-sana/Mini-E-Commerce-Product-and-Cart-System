# 📋 STEP-BY-STEP MANUAL START GUIDE

## What You See Now ❌
```
Hmmm... can't reach this page
localhost refused to connect
ERR_CONNECTION_REFUSED
```

This means **Backend is NOT running yet**.

---

## 🚀 FIX - FOLLOW THESE STEPS EXACTLY

### IMPORTANT: Do Steps in This Order!

---

## Step 1️⃣ - Check Java is Installed

**Windows or Mac or Linux:**
```bash
java -version
```

**Expected Output:**
```
openjdk version "17.0.x" 
```

❌ **If error:** 
- Download Java 17+ from: https://www.oracle.com/java/technologies/downloads/
- Install it
- Restart your computer

✅ **If success:** Continue to Step 2

---

## Step 2️⃣ - Install Maven (Most Important!)

Maven is required to build and run the backend.

### Windows:

1. Go to: https://maven.apache.org/download.cgi
2. Download: **apache-maven-3.9.x-bin.zip** (Windows-friendly version)
3. Extract it to: `C:\maven` or `C:\Program Files\maven`
4. Right-click "This PC" or "My Computer" → Properties
5. Click "Advanced system settings"
6. Click "Environment Variables" button
7. Under "System variables" click "New"
8. Add this:
   - Variable name: `MAVEN_HOME`
   - Variable value: `C:\maven` (or wherever you extracted it)
9. Click OK
10. Find "Path" variable → Click "Edit"
11. Click "New" and add: `%MAVEN_HOME%\bin`
12. Click OK all the way
13. Close ALL open terminals
14. Open a **NEW** Command Prompt
15. Type: `mvn -version`

**Expected Output:**
```
Apache Maven 3.9.x
```

✅ **If success:** Continue to Step 3  
❌ **If error:** Restart computer and try again

### Mac:
```bash
brew install maven
mvn -version
```

### Linux (Ubuntu/Debian):
```bash
sudo apt-get install maven
mvn -version
```

---

## Step 3️⃣ - Ensure MySQL is Running

### Windows:

**Open Command Prompt and run:**
```bash
net start MySQL80
```

**New Command Prompt window, type:**
```bash
mysql -u root -p root -e "SELECT 1;"
```

Expect: `1` (just a number showing connection works)

❌ **If refused connection:**
- MySQL not installed
- Download: https://dev.mysql.com/downloads/mysql/
- Install with password: `root`
- After install, run: `net start MySQL80`

### Mac:
```bash
brew services start mysql
mysql -u root -p root -e "SELECT 1;"
```

### Linux:
```bash
sudo systemctl start mysql
mysql -u root -p root -e "SELECT 1;"
```

✅ **If you see "1":** Continue to Step 4

---

## Step 4️⃣ - Create Database & Tables

**Windows Command Prompt:**
```bash
mysql -u root -p root
```

**Then paste this entire block:**
```sql
CREATE DATABASE IF NOT EXISTS ecommerce_db;
USE ecommerce_db;

CREATE TABLE IF NOT EXISTS products (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    description VARCHAR(500),
    price DOUBLE NOT NULL,
    category VARCHAR(255) NOT NULL,
    stock INT NOT NULL,
    image_url VARCHAR(500),
    created_at BIGINT NOT NULL,
    updated_at BIGINT NOT NULL,
    INDEX idx_category (category),
    INDEX idx_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS cart (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    total_amount DOUBLE NOT NULL,
    created_at BIGINT NOT NULL,
    updated_at BIGINT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS cart_items (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    cart_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INT NOT NULL,
    total_price DOUBLE NOT NULL,
    product_name VARCHAR(255),
    product_price DOUBLE,
    created_at BIGINT NOT NULL,
    FOREIGN KEY (cart_id) REFERENCES cart(id) ON DELETE CASCADE,
    INDEX idx_cart_id (cart_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO products VALUES
(1, 'Wireless Headphones', 'Premium sound quality with noise cancellation', 79.99, 'Electronics', 50, 'https://via.placeholder.com/300?text=Headphones', UNIX_TIMESTAMP()*1000, UNIX_TIMESTAMP()*1000),
(2, 'Running Shoes', 'Comfortable and durable running shoes', 89.99, 'Sports', 35, 'https://via.placeholder.com/300?text=Shoes', UNIX_TIMESTAMP()*1000, UNIX_TIMESTAMP()*1000),
(3, 'Winter Jacket', 'Stylish and warm jacket', 149.99, 'Fashion', 25, 'https://via.placeholder.com/300?text=Jacket', UNIX_TIMESTAMP()*1000, UNIX_TIMESTAMP()*1000),
(4, 'Laptop Backpack', 'Multiple compartments for laptops', 59.99, 'Accessories', 40, 'https://via.placeholder.com/300?text=Backpack', UNIX_TIMESTAMP()*1000, UNIX_TIMESTAMP()*1000),
(5, 'Gaming Mouse', 'High precision with RGB', 45.99, 'Electronics', 60, 'https://via.placeholder.com/300?text=Mouse', UNIX_TIMESTAMP()*1000, UNIX_TIMESTAMP()*1000),
(6, 'Smart Watch', 'Health monitoring smartwatch', 199.99, 'Electronics', 20, 'https://via.placeholder.com/300?text=SmartWatch', UNIX_TIMESTAMP()*1000, UNIX_TIMESTAMP()*1000),
(7, 'Yoga Mat', 'Non-slip yoga mat', 29.99, 'Sports', 45, 'https://via.placeholder.com/300?text=YogaMat', UNIX_TIMESTAMP()*1000, UNIX_TIMESTAMP()*1000),
(8, 'Coffee Maker', 'Programmable coffee maker', 69.99, 'Home', 30, 'https://via.placeholder.com/300?text=CoffeeMaker', UNIX_TIMESTAMP()*1000, UNIX_TIMESTAMP()*1000),
(9, 'USB-C Cable', 'Fast charging USB-C', 12.99, 'Accessories', 100, 'https://via.placeholder.com/300?text=Cable', UNIX_TIMESTAMP()*1000, UNIX_TIMESTAMP()*1000),
(10, 'Screen Protector', 'Tempered glass protector', 9.99, 'Accessories', 80, 'https://via.placeholder.com/300?text=Protector', UNIX_TIMESTAMP()*1000, UNIX_TIMESTAMP()*1000);

INSERT INTO cart VALUES (1, 0.0, UNIX_TIMESTAMP()*1000, UNIX_TIMESTAMP()*1000);

SELECT COUNT(*) FROM products;
```

**Expected Output:**
```
10
```

✅ **If you see "10":** Continue to Step 5

---

## Step 5️⃣ - Start Backend Server

**Open NEW Command Prompt window:**

```bash
cd d:\fsad\fasd project\Backend
```

**Then:**
```bash
mvn spring-boot:run
```

**Wait 10-20 seconds...**

**Expected Output (at the end):**
```
Started EcommerceApplication in X.X seconds
Tomcat started on port(s): 8080
Application is running...
```

✅ **Keep this window OPEN!**
❌ **If error:** Go to Troubleshooting section below

✅ Continue to Step 6 (OpenNEW terminal)

---

## Step 6️⃣ - Start Frontend Server

**Open ANOTHER NEW Command Prompt window:**

```bash
cd d:\fsad\fasd project\Frontend
```

**Then:**
```bash
npm install
```

**Wait for "added X packages"**

**Then:**
```bash
npm run dev
```

**Wait 5-10 seconds...**

**Expected Output:**
```
  ➜  Local:   http://localhost:3000/
  ➜  press h to show help
```

✅ **You should have 3 windows open now:**
1. Backend running (Terminal 1)
2. Frontend running (Terminal 2)
3. One free terminal

---

## Step 7️⃣ - Test Everything

**Open Browser and go to:**
```
http://localhost:3000
```

**You should see:**
- E-Commerce Store logo in top left
- Hero section with "Welcome to E-Commerce Store"
- "Shop Now" button
- 4 category cards

✅ **If you see this:** SUCCESS! 🎉

❌ **If blank page or error:** Check browser console (F12) for error messages

---

## Step 8️⃣ - Test Product Loading

Click "Shop Now" or go to Products page

**You should see:**
- 10 product cards in a grid
- Each with: image, name, price, category badge, "Add to Cart"
- Pagination at bottom
- Search box and filters on left

✅ **If you see products:** Everything works! 🎉

---

## 🧪 Quick Functionality Test

1. ✅ Search for "Headphones"
   - Should filter to 1 product

2. ✅ Select Category "Electronics"
   - Should show 4 products

3. ✅ Add product to cart
   - Should see "Product added to cart!"
   - Cart icon should show "1"

4. ✅ Click cart icon
   - Should see item in cart
   - Can change quantity
   - Shows total amount

5. ✅ Go back to products
   - Should work smoothly

---

## 🚨 TROUBLESHOOTING

### Error: "mvn command not found"
**Fix:**
- Maven not installed correctly
- Restart computer
- Make sure `mvn -version` works

### Error: "Could not connect to MySQL"
**Fix:**
```bash
net start MySQL80
mysql -u root -p root -e "SELECT 1;"
```

### Error: "Tomcat port 8080 already in use"
**Fix:**
```bash
netstat -ano | findstr :8080
taskkill /PID <PID> /F
# Then restart backend
```

### Error: "Module not found react"
**Fix:**
```bash
cd Frontend
npm install
npm run dev
```

### Backend shows error about database
**Fix:**
- Check MySQL is running
- Verify database created: `mysql -u root -p root ecommerce_db -e "SELECT COUNT(*) FROM products;"`
- Should return: 10

### Frontend shows "Cannot GET /products"
**Fix:**
- Make sure BOTH backend and frontend are running
- Backend must start FIRST
- Check backend is on port 8080

### Products don't load in frontend
**Fix:**
- Check browser console (F12) for errors
- Go to: http://localhost:8080/api/products
- Should see JSON with 10 products
- If error, backend is not running

---

## ✅ You're Done!

Your complete application is now running:

| Component | URL | Status |
|-----------|-----|--------|
| Frontend | http://localhost:3000 | ✅ Running |
| Backend | http://localhost:8080/api | ✅ Running |
| Database | localhost:3306 | ✅ Running |

**You can now:**
- Browse products
- Search and filter
- Add items to cart
- View cart
- All data saves in MySQL

---

## 📞 Quick Reference Commands

```bash
# Check everything
java -version
mvn -version
node -v
npm -v
mysql -u root -p root -e "SELECT 1;"

# Start backend (Terminal 1)
cd d:\fsad\fasd project\Backend
mvn spring-boot:run

# Start frontend (Terminal 2)
cd d:\fsad\fasd project\Frontend
npm run dev

# Restart MySQL
net start MySQL80

# Kill port 8080
netstat -ano | findstr :8080
taskkill /PID <PID> /F
```

---

**Version:** 1.0.0  
**Status:** Ready! 🚀
