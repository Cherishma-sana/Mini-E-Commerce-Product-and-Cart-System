package com.ecommerce.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Positive;

/**
 * Product DTO for API requests and responses
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class ProductDTO {
    private Long id;

    @NotBlank(message = "Product name cannot be blank")
    private String name;

    private String description;

    @Positive(message = "Price must be greater than 0")
    private Double price;

    @NotBlank(message = "Category cannot be blank")
    private String category;

    @Positive(message = "Stock must be greater than or equal to 0")
    private Integer stock;

    private String imageUrl;

    private Long createdAt;
    private Long updatedAt;
}
