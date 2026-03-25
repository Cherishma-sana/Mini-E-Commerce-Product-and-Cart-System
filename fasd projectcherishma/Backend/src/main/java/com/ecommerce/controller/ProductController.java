package com.ecommerce.controller;

import com.ecommerce.dto.ApiResponse;
import com.ecommerce.dto.ProductDTO;
import com.ecommerce.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;
import jakarta.validation.Valid;
import jakarta.validation.constraints.Positive;
import java.util.List;

/**
 * Product Controller - REST API endpoints for Product operations
 */
@RestController
@RequestMapping("/products")
@Validated
@CrossOrigin(origins = "*", maxAge = 3600)
public class ProductController {

    @Autowired
    private ProductService productService;

    /**
     * GET /products - Get all products with pagination
     */
    @GetMapping
    public ResponseEntity<ApiResponse<List<ProductDTO>>> getAllProducts(
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size,
            @RequestParam(defaultValue = "id") String sortBy,
            @RequestParam(defaultValue = "DESC") Sort.Direction direction) {

        Pageable pageable = PageRequest.of(page, size, Sort.by(direction, sortBy));
        Page<ProductDTO> products = productService.getAllProducts(pageable);

        ApiResponse<List<ProductDTO>> response = new ApiResponse<>(
                true,
                "Products retrieved successfully",
                products.getContent()
        );
        return new ResponseEntity<>(response, HttpStatus.OK);
    }

    /**
     * GET /products/{id} - Get product by ID
     */
    @GetMapping("/{id}")
    public ResponseEntity<ApiResponse<ProductDTO>> getProductById(
            @PathVariable @Positive(message = "Product ID must be positive") Long id) {

        ProductDTO product = productService.getProductById(id);

        ApiResponse<ProductDTO> response = new ApiResponse<>(
                true,
                "Product retrieved successfully",
                product
        );
        return new ResponseEntity<>(response, HttpStatus.OK);
    }

    /**
     * GET /products/category/{category} - Get products by category
     */
    @GetMapping("/category/{category}")
    public ResponseEntity<ApiResponse<Page<ProductDTO>>> getProductsByCategory(
            @PathVariable String category,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size) {

        Pageable pageable = PageRequest.of(page, size);
        Page<ProductDTO> products = productService.getProductsByCategory(category, pageable);

        ApiResponse<Page<ProductDTO>> response = new ApiResponse<>(
                true,
                "Products retrieved successfully",
                products
        );
        return new ResponseEntity<>(response, HttpStatus.OK);
    }

    /**
     * GET /products/search - Search products by name
     */
    @GetMapping("/search")
    public ResponseEntity<ApiResponse<List<ProductDTO>>> searchProducts(
            @RequestParam String name) {

        List<ProductDTO> products = productService.searchProducts(name);

        ApiResponse<List<ProductDTO>> response = new ApiResponse<>(
                true,
                "Products found: " + products.size(),
                products
        );
        return new ResponseEntity<>(response, HttpStatus.OK);
    }

    /**
     * GET /products/search/filter - Search products by category and name
     */
    @GetMapping("/search/filter")
    public ResponseEntity<ApiResponse<List<ProductDTO>>> searchProductsByFilter(
            @RequestParam String category,
            @RequestParam String name) {

        List<ProductDTO> products = productService.searchProductsByCategoryAndName(category, name);

        ApiResponse<List<ProductDTO>> response = new ApiResponse<>(
                true,
                "Products found: " + products.size(),
                products
        );
        return new ResponseEntity<>(response, HttpStatus.OK);
    }

    /**
     * GET /products/categories - Get all categories
     */
    @GetMapping("/util/categories")
    public ResponseEntity<ApiResponse<List<String>>> getAllCategories() {

        List<String> categories = productService.getAllCategories();

        ApiResponse<List<String>> response = new ApiResponse<>(
                true,
                "Categories retrieved successfully",
                categories
        );
        return new ResponseEntity<>(response, HttpStatus.OK);
    }

    /**
     * POST /products - Create new product
     */
    @PostMapping
    public ResponseEntity<ApiResponse<ProductDTO>> createProduct(
            @Valid @RequestBody ProductDTO productDTO) {

        ProductDTO createdProduct = productService.createProduct(productDTO);

        ApiResponse<ProductDTO> response = new ApiResponse<>(
                true,
                "Product created successfully",
                createdProduct
        );
        return new ResponseEntity<>(response, HttpStatus.CREATED);
    }

    /**
     * PUT /products/{id} - Update product
     */
    @PutMapping("/{id}")
    public ResponseEntity<ApiResponse<ProductDTO>> updateProduct(
            @PathVariable @Positive(message = "Product ID must be positive") Long id,
            @Valid @RequestBody ProductDTO productDTO) {

        ProductDTO updatedProduct = productService.updateProduct(id, productDTO);

        ApiResponse<ProductDTO> response = new ApiResponse<>(
                true,
                "Product updated successfully",
                updatedProduct
        );
        return new ResponseEntity<>(response, HttpStatus.OK);
    }

    /**
     * DELETE /products/{id} - Delete product
     */
    @DeleteMapping("/{id}")
    public ResponseEntity<ApiResponse<String>> deleteProduct(
            @PathVariable @Positive(message = "Product ID must be positive") Long id) {

        productService.deleteProduct(id);

        ApiResponse<String> response = new ApiResponse<>(
                true,
                "Product deleted successfully"
        );
        return new ResponseEntity<>(response, HttpStatus.OK);
    }
}
