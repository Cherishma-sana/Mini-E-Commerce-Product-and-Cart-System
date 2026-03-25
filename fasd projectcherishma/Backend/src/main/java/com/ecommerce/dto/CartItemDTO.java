package com.ecommerce.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import jakarta.validation.constraints.Positive;

/**
 * CartItem DTO for API requests and responses
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class CartItemDTO {
    private Long id;

    @Positive(message = "Product ID must be greater than 0")
    private Long productId;

    @Positive(message = "Quantity must be greater than 0")
    private Integer quantity;

    private Double totalPrice;
    private String productName;
    private Double productPrice;
}
