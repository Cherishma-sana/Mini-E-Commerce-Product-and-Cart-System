# 🎯 QUICK ACTION PLAN - Run Your E-Commerce App

## The Problem Right Now
You tried to access: `http://localhost:8080/api`  
Result: **Connection Refused** ❌

**Why?** The backend is NOT running yet.

---

## The Solution - 3 Easy Steps

### ✅ STEP 1: Install Maven (One Time)

Maven is a tool needed to run the backend.

**Windows:**
1. Download from: https://maven.apache.org/download.cgi (apache-maven-3.9.x-bin.zip)
2. Extract to: `C:\maven`
3. Add to System Environment Variables:
   - MAVEN_HOME = C:\maven
   - Add to PATH: %MAVEN_HOME%\bin
4. Restart Command Prompt
5. Test: `mvn -version`

**Mac:** `brew install maven`  
**Linux:** `sudo apt-get install maven`

---

### ✅ STEP 2: Setup Database (One Time)

```bash
# START MySQL SERVICE
net start MySQL80

# Connect to MySQL
mysql -u root -p root

# Copy and run database setup (paste entire content of):
# Backend/src/main/resources/database.sql

# Verify
SELECT COUNT(*) FROM products;  # Should show: 10
```

---

### ✅ STEP 3: Start Both Servers

**Terminal 1 - Backend:**
```bash
cd d:\fsad\fasd project\Backend
mvn spring-boot:run
```
Wait for: "Started EcommerceApplication"

**Terminal 2 - Frontend:**
```bash
cd d:\fsad\fasd project\Frontend
npm install
npm run dev
```
Wait for: "ready in XXX ms"

**Terminal 3 (optional):**
Available for testing commands

---

## 🌐 Test in Browser

| URL | Expected |
|-----|----------|
| http://localhost:3000 | E-Commerce homepage loads ✅ |
| http://localhost:8080/api/products | JSON with 10 products ✅ |
| Search "Headphones" | 1 product found ✅ |
| Add to cart | Item added notification ✅ |

---

## 📊 What This App Does

✅ Display 10 products  
✅ Search & filter by category  
✅ Sort by price/name  
✅ Add items to shopping cart  
✅ Modify quantities  
✅ All data saved in MySQL  

---

## 📁 Your Project Structure

```
d:\fsad\fasd project\
├── Backend\        ← Java/Spring Boot API
├── Frontend\       ← React web app
└── *.md files      ← Guides & documentation
```

---

## 💡 Quick Fixes If Issues Arise

| Issue | Fix |
|-------|-----|
| mvn command not found | Install Maven (Step 1) |
| Connection refused | Start backend first |
| MySQL error | Run: `net start MySQL80` |
| Port already in use | Change port or kill process |
| Blank frontend page | Check browser console (F12) |

---

## 📖 Full Documentation Files

- **START_HERE.md** ← You are here!
- **INSTALLATION_GUIDE.md** - Detailed installation
- **CONNECTION_TROUBLESHOOTING.md** - Troubleshooting guide
- **QUICK_REFERENCE.md** - Commands & tips
- **API_DOCUMENTATION.md** - API reference
- **README.md** - Full project overview

---

## ✨ That's It!

Once both are running:
1. Open http://localhost:3000
2. Browse products
3. Add to cart
4. Enjoy! 🎉

---

**Status:** Ready to run!  
**Questions?** See the .md files in the project folder.
