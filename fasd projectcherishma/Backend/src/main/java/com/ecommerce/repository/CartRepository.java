package com.ecommerce.repository;

import com.ecommerce.entity.Cart;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

/**
 * Cart Repository Interface
 * Provides CRUD operations for Cart entity
 */
@Repository
public interface CartRepository extends JpaRepository<Cart, Long> {
}
