# E-Commerce Backend Setup Guide

## Prerequisites
- Java 17 or higher
- Maven 3.6.0 or higher
- MySQL 8.0 or higher

## Setup Instructions

### 1. Database Setup

1. Install MySQL and start the MySQL server
2. Create the database and tables by running:
   ```sql
   mysql -u root -p < src/main/resources/database.sql
   ```
   Or execute the SQL queries in MySQL Workbench/CLI

3. If you use a different username/password, update `application.properties`:
   ```properties
   spring.datasource.username=your_username
   spring.datasource.password=your_password
   ```

### 2. Build the Project

```bash
# Navigate to Backend directory
cd Backend

# Build using Maven
mvn clean install
```

### 3. Run the Application

```bash
# Option 1: Using Maven
mvn spring-boot:run

# Option 2: Run the JAR file
java -jar target/ecommerce-api-1.0.0.jar
```

The application will start on `http://localhost:8080`

## API Endpoints

### Products API
- `GET /api/products` - Get all products (with pagination)
- `GET /api/products/{id}` - Get product by ID
- `POST /api/products` - Create new product
- `PUT /api/products/{id}` - Update product
- `DELETE /api/products/{id}` - Delete product
- `GET /api/products/category/{category}` - Get products by category
- `GET /api/products/search?name=value` - Search products
- `GET /api/products/util/categories` - Get all categories

### Cart API
- `GET /api/cart` - Get or create default cart
- `GET /api/cart/{cartId}` - Get cart by ID
- `POST /api/cart/add?cartId=1&productId=1&quantity=1` - Add to cart
- `PUT /api/cart/update?cartId=1&cartItemId=1&quantity=2` - Update quantity
- `DELETE /api/cart/remove?cartId=1&cartItemId=1` - Remove from cart
- `DELETE /api/cart/clear?cartId=1` - Clear cart

## Project Structure

```
Backend/
├── src/main/java/com/ecommerce/
│   ├── config/          # Configuration classes
│   ├── controller/      # REST endpoints
│   ├── entity/          # JPA entities
│   ├── repository/      # Data access layer
│   ├── service/         # Business logic
│   ├── exception/       # Custom exceptions & handlers
│   └── dto/             # Data Transfer Objects
├── src/main/resources/
│   ├── application.properties    # Configuration
│   └── database.sql             # Database schema
└── pom.xml              # Maven configuration
```

## Database Configuration

Default configuration in `application.properties`:
```properties
spring.datasource.url=jdbc:mysql://localhost:3306/ecommerce_db
spring.datasource.username=root
spring.datasource.password=root
```

Modify these values as per your MySQL setup.

## Testing with Postman

1. Import the API endpoints into Postman
2. Test Product CRUD operations
3. Test Cart operations
4. Verify error handling

## Notes
- The application uses Hibernate ORM with JPA
- All endpoints support CORS for frontend communication
- Default cart ID is 1 for the demo
- Pagination is supported on the products endpoint
