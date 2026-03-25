# 🛍️ E-Commerce Product & Cart Management System

A full-stack e-commerce web application with a modern, responsive UI and scalable backend architecture.

![E-Commerce Store](https://img.shields.io/badge/Status-Production%20Ready-brightgreen)
![License](https://img.shields.io/badge/License-MIT-blue)

---

## 📋 Table of Contents

- [Features](#features)
- [Technology Stack](#technology-stack)
- [Project Structure](#project-structure)
- [Quick Start](#quick-start)
- [API Endpoints](#api-endpoints)
- [Setup Instructions](#setup-instructions)
- [Troubleshooting](#troubleshooting)
- [Contributing](#contributing)

---

## ✨ Features

### Frontend Features
✅ **Responsive Design** - Mobile, Tablet, and Desktop support using Bootstrap 5
✅ **Product Listing** - Grid view with product cards
✅ **Search & Filter** - Search by name, filter by category
✅ **Sorting** - Sort by price (low-high, high-low) and name
✅ **Pagination** - 12 items per page
✅ **Product Details** - Detailed view with stock info
✅ **Shopping Cart** - Add, update, remove items
✅ **Order Summary** - Total calculation with shipping and tax
✅ **Modern UI** - Smooth animations and transitions
✅ **Loading States** - Spinners for better UX

### Backend Features
✅ **RESTful API** - Clean, well-documented endpoints
✅ **Spring Boot** - Modern Java framework
✅ **JPA/Hibernate** - ORM for database operations
✅ **MySQL Database** - Reliable data persistence
✅ **Exception Handling** - Global error handling with custom exceptions
✅ **CORS Support** - Cross-origin requests enabled
✅ **Input Validation** - Request body and parameter validation
✅ **Transactional Behavior** - ACID compliance
✅ **Layered Architecture** - Clean separation of concerns

---

## 🛠️ Technology Stack

### Frontend
- **React 18** - JavaScript library for UI
- **Vite** - Next generation build tool
- **Bootstrap 5** - CSS framework
- **Axios** - HTTP client
- **React Router** - Client-side routing

### Backend
- **Spring Boot 3.1** - Java framework
- **Spring Data JPA** - Data access layer
- **Hibernate** - ORM
- **MySQL 8.0** - Database
- **Maven** - Build tool

### Development Tools
- **Node.js 16+**
- **JDK 17+**
- **Maven 3.8+**
- **Postman** - API testing
- **VS Code / IntelliJ IDEA**

---

## 📂 Project Structure

```
fasd project/
├── Backend/                           # Spring Boot Application
│   ├── src/main/java/com/ecommerce/
│   │   ├── EcommerceApplication.java  # Main application class
│   │   ├── controller/                # REST Controllers
│   │   │   ├── CartController.java
│   │   │   └── ProductController.java
│   │   ├── service/                   # Business Logic
│   │   │   ├── CartService.java
│   │   │   └── ProductService.java
│   │   ├── entity/                    # JPA Entities
│   │   │   ├── Product.java
│   │   │   ├── Cart.java
│   │   │   └── CartItem.java
│   │   ├── repository/                # Data Access
│   │   │   ├── CartRepository.java
│   │   │   ├── CartItemRepository.java
│   │   │   └── ProductRepository.java
│   │   ├── dto/                       # Data Transfer Objects
│   │   │   ├── ApiResponse.java
│   │   │   ├── ProductDTO.java
│   │   │   ├── CartDTO.java
│   │   │   └── CartItemDTO.java
│   │   ├── exception/                 # Custom Exceptions
│   │   │   ├── ProductNotFoundException.java
│   │   │   ├── CartNotFoundException.java
│   │   │   ├── CartItemNotFoundException.java
│   │   │   ├── OutOfStockException.java
│   │   │   └── GlobalExceptionHandler.java
│   │   └── config/                    # Configuration
│   │       └── CorsConfig.java
│   ├── src/main/resources/
│   │   ├── application.properties     # Configuration
│   │   └── database.sql               # Schema & Sample Data
│   ├── pom.xml                        # Maven Dependencies
│   └── README.md
│
├── Frontend/                          # React Application
│   ├── src/
│   │   ├── components/
│   │   │   ├── Navbar.jsx             # Navigation bar
│   │   │   ├── Footer.jsx             # Footer
│   │   │   ├── ProductCard.jsx        # Product card component
│   │   │   ├── Navbar.css
│   │   │   ├── Footer.css
│   │   │   └── ProductCard.css
│   │   ├── pages/
│   │   │   ├── Home.jsx               # Home page
│   │   │   ├── Products.jsx           # Products listing
│   │   │   ├── ProductDetail.jsx      # Product details
│   │   │   ├── Cart.jsx               # Shopping cart
│   │   │   ├── Home.css
│   │   │   ├── Products.css
│   │   │   ├── ProductDetail.css
│   │   │   └── Cart.css
│   │   ├── context/
│   │   │   └── CartContext.jsx        # Global cart state
│   │   ├── services/
│   │   │   └── api.js                 # Axios API calls
│   │   ├── App.jsx                    # Main app component
│   │   ├── main.jsx                   # Entry point
│   │   ├── index.css                  # Global styles
│   │   └── App.css
│   ├── index.html                     # HTML template
│   ├── package.json                   # Dependencies
│   ├── vite.config.js                 # Vite configuration
│   └── README.md
│
├── SETUP_GUIDE.md                     # Detailed setup instructions
├── README.md                          # This file
├── start.bat                          # Windows quick start
├── start.sh                           # Mac/Linux quick start
└── .gitignore
```

---

## 🚀 Quick Start

### Option 1: Using Quick Start Scripts (Recommended)

**Windows:**
```bash
# Run from project root
start.bat
```

**Mac/Linux:**
```bash
# Run from project root
chmod +x start.sh
./start.sh
```

### Option 2: Manual Start

**Terminal 1 - Backend:**
```bash
cd Backend
mvn spring-boot:run
```

**Terminal 2 - Frontend:**
```bash
cd Frontend
npm install
npm run dev
```

### Access the Application
- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:8080/api
- **Database**: localhost:3306 (MySQL)

---

## 📡 API Endpoints

### Product Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/products` | Get all products |
| GET | `/products/{id}` | Get product by ID |
| POST | `/products` | Create product |
| PUT | `/products/{id}` | Update product |
| DELETE | `/products/{id}` | Delete product |

### Cart Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/cart` | Get default cart |
| POST | `/cart/add` | Add item to cart |
| PUT | `/cart/update` | Update item quantity |
| DELETE | `/cart/remove/{itemId}` | Remove item from cart |
| DELETE | `/cart/clear` | Clear cart |

### Sample Requests

**Get All Products**
```bash
curl -X GET http://localhost:8080/api/products
```

**Add to Cart**
```bash
curl -X POST http://localhost:8080/api/cart/add \
  -H "Content-Type: application/json" \
  -d '{"productId": 1, "quantity": 2}'
```

**Get Cart**
```bash
curl -X GET http://localhost:8080/api/cart
```

---

## 🔧 Setup Instructions

### Detailed Setup
See [SETUP_GUIDE.md](SETUP_GUIDE.md) for step-by-step instructions.

### Requirements
- MySQL Server 8.0+ (username: `root`, password: `root`)
- Java JDK 17+
- Node.js 16+
- Maven 3.8+

### Database Configuration
The application is pre-configured with:
- Database: `ecommerce_db`
- Default Cart ID: `1`
- Sample Products: 10 items
- Tables: `products`, `cart`, `cart_items`

---

## 🎨 Features In Detail

### Product Listing
- Grid layout with 3 columns (responsive)
- Product cards with image, name, price, category
- Stock indicator
- Quick add to cart
- Category badges

### Search & Filter
- Search by product name or description
- Filter by 6 categories
- Multiple filter combinations
- Real-time filtering

### Sorting Options
- By Name (A-Z)
- By Price (Low to High)
- By Price (High to Low)

### Pagination
- 12 items per page
- Page navigation
- Item count display

### Shopping Cart
- Item quantity adjustment
- Remove item functionality
- Order summary with:
  - Subtotal
  - Shipping ($10)
  - Tax (10%)
  - Total

### Product Details
- Full product information
- Stock availability
- Image with zoom effect
- Detailed description
- Features list
- Add to cart with quantity

---

## 🧪 Testing

### Frontend Testing
1. Open http://localhost:3000
2. Browse products on landing page
3. Test search and filters
4. Add products to cart
5. Modify cart quantities
6. View order summary

### Backend Testing (Postman)
1. Import collection or test manually
2. Test each endpoint
3. Verify responses
4. Check error handling

### Database Testing
```sql
-- In MySQL
USE ecommerce_db;
SELECT * FROM products;
SELECT * FROM cart;
SELECT * FROM cart_items;
```

---

## 🐛 Troubleshooting

### Port Already in Use
```bash
# Change backend port in application.properties
server.port=8081

# Change frontend port
npm run dev -- --port 3001
```

### MySQL Connection Error
- Verify MySQL is running
- Check credentials: username=`root`, password=`root`
- Ensure database `ecommerce_db` exists

### Dependencies Not Installing
```bash
# Clear cache and reinstall
rm -rf node_modules package-lock.json
npm install

# For backend
mvn clean install -U
```

### CORS Errors
- Backend CORS is pre-configured
- Verify API URL in `src/services/api.js`
- Check network tab in browser DevTools

### Products Not Loading
1. Check MySQL database has data
2. Verify backend is running (http://localhost:8080/api/products)
3. Check browser console for errors
4. Test API with Postman

---

## 📚 Database Schema

### Products Table
```sql
products (
  id (PK),
  name,
  description,
  price,
  category,
  stock,
  image_url,
  created_at,
  updated_at
)
```

### Cart Table
```sql
cart (
  id (PK),
  total_amount,
  created_at,
  updated_at
)
```

### CartItems Table
```sql
cart_items (
  id (PK),
  cart_id (FK),
  product_id,
  quantity,
  total_price,
  product_name,
  product_price,
  created_at
)
```

---

## 🔐 Security Considerations

- Input validation on frontend and backend
- JPA prevents SQL injection
- CORS configured for security
- No sensitive data in logs
- Use HTTPS in production
- Implement authentication before production

---

## 📈 Performance Optimizations

- Lazy loading of product images
- Pagination to limit data
- Efficient database queries with indexes
- Memoized components in React
- CSS optimization
- Minified builds

---

## 🆘 Support

### Common Issues

| Issue | Solution |
|-------|----------|
| MySQL not starting | Check service, restart computer |
| Port in use | Kill process or change port |
| Dependencies fail | Clear cache, reinstall |
| CORS error | Check API URL configuration |
| Products not showing | Verify database, check network tab |

### Getting Help
1. Review [SETUP_GUIDE.md](SETUP_GUIDE.md)
2. Check browser console (F12)
3. Check backend logs
4. Test with Postman
5. Verify all services running

---

## 📝 Credentials

**MySQL:**
- Username: `root`
- Password: `root`
- Database: `ecommerce_db`

**Default Cart:**
- ID: `1`
- Pre-created with sample products

---

## 🤝 Contributing

1. Clone the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

---

## 📄 License

This project is licensed under the MIT License.

---

## 🎯 Next Steps

### To Extend This Project:

1. **Add User Authentication**
   - JWT tokens
   - User registration/login
   - Per-user carts

2. **Payment Integration**
   - Stripe/PayPal
   - Order management
   - Invoice generation

3. **Admin Dashboard**
   - Product management
   - Order history
   - Sales analytics

4. **Advanced Features**
   - Wishlist
   - Product reviews
   - Recommendations
   - Coupons/Discounts

5. **Deployment**
   - Frontend: Vercel, Netlify
   - Backend: AWS, Heroku, DigitalOcean
   - Database: AWS RDS, DigitalOcean

---

## 📞 Contact

For questions or support, please refer to the setup guide or check the application logs.

---

**Built with ❤️ | E-Commerce Store**

Last Updated: March 2024
