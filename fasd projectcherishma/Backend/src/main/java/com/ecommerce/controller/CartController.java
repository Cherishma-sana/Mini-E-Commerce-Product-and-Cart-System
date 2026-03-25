package com.ecommerce.controller;

import com.ecommerce.dto.ApiResponse;
import com.ecommerce.dto.CartDTO;
import com.ecommerce.dto.CartItemDTO;
import com.ecommerce.service.CartService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;
import jakarta.validation.Valid;
import jakarta.validation.constraints.Positive;

/**
 * Cart Controller - REST API endpoints for Cart operations
 */
@RestController
@RequestMapping("/cart")
@Validated
@CrossOrigin(origins = "*", maxAge = 3600)
public class CartController {

    @Autowired
    private CartService cartService;

    /**
     * GET /cart - Get or create default cart
     */
    @GetMapping
    public ResponseEntity<ApiResponse<CartDTO>> getOrCreateCart() {
        CartDTO cart = cartService.getOrCreateCart();

        ApiResponse<CartDTO> response = new ApiResponse<>(
                true,
                "Cart retrieved successfully",
                cart
        );
        return new ResponseEntity<>(response, HttpStatus.OK);
    }

    /**
     * GET /cart/{cartId} - Get cart by ID
     */
    @GetMapping("/{cartId}")
    public ResponseEntity<ApiResponse<CartDTO>> getCartById(
            @PathVariable @Positive(message = "Cart ID must be positive") Long cartId) {

        CartDTO cart = cartService.getCartById(cartId);

        ApiResponse<CartDTO> response = new ApiResponse<>(
                true,
                "Cart retrieved successfully",
                cart
        );
        return new ResponseEntity<>(response, HttpStatus.OK);
    }

    /**
     * POST /cart/add - Add item to cart
     */
    @PostMapping("/add")
    public ResponseEntity<ApiResponse<CartDTO>> addToCart(
            @Valid @RequestBody CartItemDTO cartItemDTO) {

        CartDTO updatedCart = cartService.addToCart(1L, cartItemDTO.getProductId(), cartItemDTO.getQuantity());

        ApiResponse<CartDTO> response = new ApiResponse<>(
                true,
                "Item added to cart successfully",
                updatedCart
        );
        return new ResponseEntity<>(response, HttpStatus.OK);
    }

    /**
     * PUT /cart/update - Update cart item quantity
     */
    @PutMapping("/update")
    public ResponseEntity<ApiResponse<CartDTO>> updateCartItem(
            @Valid @RequestBody CartItemDTO cartItemDTO) {

        CartDTO updatedCart = cartService.updateCartItemQuantity(1L, cartItemDTO.getId(), cartItemDTO.getQuantity());

        ApiResponse<CartDTO> response = new ApiResponse<>(
                true,
                "Cart item updated successfully",
                updatedCart
        );
        return new ResponseEntity<>(response, HttpStatus.OK);
    }

    /**
     * DELETE /cart/remove/{cartItemId} - Remove item from cart
     */
    @DeleteMapping("/remove/{cartItemId}")
    public ResponseEntity<ApiResponse<CartDTO>> removeFromCart(
            @PathVariable @Positive(message = "Cart Item ID must be positive") Long cartItemId) {

        CartDTO updatedCart = cartService.removeFromCart(1L, cartItemId);

        ApiResponse<CartDTO> response = new ApiResponse<>(
                true,
                "Item removed from cart successfully",
                updatedCart
        );
        return new ResponseEntity<>(response, HttpStatus.OK);
    }

    /**
     * DELETE /cart/clear - Clear all items from cart
     */
    @DeleteMapping("/clear")
    public ResponseEntity<ApiResponse<CartDTO>> clearCart() {

        CartDTO clearedCart = cartService.clearCart(1L);

        ApiResponse<CartDTO> response = new ApiResponse<>(
                true,
                "Cart cleared successfully",
                clearedCart
        );
        return new ResponseEntity<>(response, HttpStatus.OK);
    }
}
