package com.ecommerce.repository;

import com.ecommerce.entity.Product;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import java.util.List;

/**
 * Product Repository Interface
 * Provides CRUD and custom query operations for Product entity
 */
@Repository
public interface ProductRepository extends JpaRepository<Product, Long> {

    /**
     * Find products by category
     */
    List<Product> findByCategory(String category);

    /**
     * Search products by name (case-insensitive)
     */
    @Query("SELECT p FROM Product p WHERE LOWER(p.name) LIKE LOWER(CONCAT('%', :name, '%'))")
    List<Product> searchByName(@Param("name") String name);

    /**
     * Find products by category and search term
     */
    @Query("SELECT p FROM Product p WHERE p.category = :category AND LOWER(p.name) LIKE LOWER(CONCAT('%', :name, '%'))")
    List<Product> findByCategoryAndName(@Param("category") String category, @Param("name") String name);

    /**
     * Get all distinct categories
     */
    @Query("SELECT DISTINCT p.category FROM Product p")
    List<String> findAllCategories();

    /**
     * Check if product is in stock
     */
    @Query("SELECT CASE WHEN p.stock > 0 THEN true ELSE false END FROM Product p WHERE p.id = :productId")
    boolean isInStock(@Param("productId") Long productId);
}
