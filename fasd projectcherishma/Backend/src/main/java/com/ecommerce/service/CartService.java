package com.ecommerce.service;

import com.ecommerce.dto.CartDTO;
import com.ecommerce.dto.CartItemDTO;
import com.ecommerce.entity.Cart;
import com.ecommerce.entity.CartItem;
import com.ecommerce.entity.Product;
import com.ecommerce.exception.CartNotFoundException;
import com.ecommerce.exception.CartItemNotFoundException;
import com.ecommerce.exception.OutOfStockException;
import com.ecommerce.repository.CartItemRepository;
import com.ecommerce.repository.CartRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

/**
 * Cart Service - Contains business logic for Cart operations
 */
@Service
@Transactional
public class CartService {

    @Autowired
    private CartRepository cartRepository;

    @Autowired
    private CartItemRepository cartItemRepository;

    @Autowired
    private ProductService productService;

    /**
     * Get or create default cart
     */
    public CartDTO getOrCreateCart() {
        // For this demo, we'll use a default cart with ID 1
        // In a real application, you'd have user-specific carts
        Optional<Cart> existingCart = cartRepository.findById(1L);
        
        if (existingCart.isPresent()) {
            return convertToDTO(existingCart.get());
        }

        Cart newCart = new Cart();
        newCart.setTotalAmount(0.0);
        Cart savedCart = cartRepository.save(newCart);
        return convertToDTO(savedCart);
    }

    /**
     * Get cart by ID
     */
    public CartDTO getCartById(Long cartId) {
        Cart cart = cartRepository.findById(cartId)
                .orElseThrow(() -> new CartNotFoundException("Cart not found with ID: " + cartId));
        return convertToDTO(cart);
    }

    /**
     * Add item to cart
     */
    public CartDTO addToCart(Long cartId, Long productId, Integer quantity) {
        Cart cart = cartRepository.findById(cartId)
                .orElseThrow(() -> new CartNotFoundException("Cart not found with ID: " + cartId));

        // Validate product exists and is in stock
        Product product = productService.getProductEntityById(productId);
        if (product.getStock() < quantity) {
            throw new OutOfStockException("Insufficient stock for product: " + product.getName() + 
                    ". Available: " + product.getStock() + ", Requested: " + quantity);
        }

        // Check if item already exists in cart
        Optional<CartItem> existingItem = cartItemRepository.findByCartIdAndProductId(cartId, productId);

        if (existingItem.isPresent()) {
            // Update quantity
            CartItem cartItem = existingItem.get();
            Integer newQuantity = cartItem.getQuantity() + quantity;
            
            if (product.getStock() < newQuantity) {
                throw new OutOfStockException("Insufficient stock for product: " + product.getName() + 
                        ". Available: " + product.getStock() + ", Requested: " + newQuantity);
            }

            cartItem.setQuantity(newQuantity);
            cartItem.setTotalPrice(product.getPrice() * newQuantity);
            cartItemRepository.save(cartItem);
        } else {
            // Create new cart item
            CartItem cartItem = new CartItem();
            cartItem.setProductId(productId);
            cartItem.setQuantity(quantity);
            cartItem.setProductName(product.getName());
            cartItem.setProductPrice(product.getPrice());
            cartItem.setTotalPrice(product.getPrice() * quantity);
            cartItem.setCart(cart);
            cartItemRepository.save(cartItem);
        }

        // Recalculate cart totals
        cart.recalculateTotal();
        cartRepository.save(cart);

        return convertToDTO(cart);
    }

    /**
     * Update cart item quantity
     */
    public CartDTO updateCartItemQuantity(Long cartId, Long cartItemId, Integer quantity) {
        Cart cart = cartRepository.findById(cartId)
                .orElseThrow(() -> new CartNotFoundException("Cart not found with ID: " + cartId));

        CartItem cartItem = cartItemRepository.findById(cartItemId)
                .orElseThrow(() -> new CartItemNotFoundException("Cart item not found with ID: " + cartItemId));

        if (!cartItem.getCart().getId().equals(cartId)) {
            throw new CartItemNotFoundException("Cart item does not belong to this cart");
        }

        Product product = productService.getProductEntityById(cartItem.getProductId());

        if (quantity <= 0) {
            cartItemRepository.delete(cartItem);
        } else {
            if (product.getStock() < quantity) {
                throw new OutOfStockException("Insufficient stock for product: " + product.getName() + 
                        ". Available: " + product.getStock() + ", Requested: " + quantity);
            }
            cartItem.setQuantity(quantity);
            cartItem.setTotalPrice(product.getPrice() * quantity);
            cartItemRepository.save(cartItem);
        }

        // Recalculate cart totals
        cart.recalculateTotal();
        cartRepository.save(cart);

        return convertToDTO(cart);
    }

    /**
     * Remove item from cart
     */
    public CartDTO removeFromCart(Long cartId, Long cartItemId) {
        Cart cart = cartRepository.findById(cartId)
                .orElseThrow(() -> new CartNotFoundException("Cart not found with ID: " + cartId));

        CartItem cartItem = cartItemRepository.findById(cartItemId)
                .orElseThrow(() -> new CartItemNotFoundException("Cart item not found with ID: " + cartItemId));

        if (!cartItem.getCart().getId().equals(cartId)) {
            throw new CartItemNotFoundException("Cart item does not belong to this cart");
        }

        cartItemRepository.delete(cartItem);

        // Recalculate cart totals
        cart.recalculateTotal();
        cartRepository.save(cart);

        return convertToDTO(cart);
    }

    /**
     * Clear cart
     */
    public CartDTO clearCart(Long cartId) {
        Cart cart = cartRepository.findById(cartId)
                .orElseThrow(() -> new CartNotFoundException("Cart not found with ID: " + cartId));

        cart.getCartItems().clear();
        cart.setTotalAmount(0.0);
        cartRepository.save(cart);

        return convertToDTO(cart);
    }

    /**
     * Convert Cart entity to DTO
     */
    private CartDTO convertToDTO(Cart cart) {
        CartDTO dto = new CartDTO();
        dto.setId(cart.getId());
        dto.setCreatedAt(cart.getCreatedAt());
        dto.setUpdatedAt(cart.getUpdatedAt());
        
        List<CartItemDTO> itemDTOs = cart.getCartItems().stream()
                .map(this::convertCartItemToDTO)
                .collect(Collectors.toList());

        dto.setCartItems(itemDTOs);
        dto.setTotalAmount(cart.getTotalAmount());
        dto.setItemCount(cart.getCartItems().size());
        
        return dto;
    }

    /**
     * Convert CartItem entity to DTO
     */
    private CartItemDTO convertCartItemToDTO(CartItem cartItem) {
        CartItemDTO dto = new CartItemDTO();
        dto.setId(cartItem.getId());
        dto.setProductId(cartItem.getProductId());
        dto.setQuantity(cartItem.getQuantity());
        dto.setTotalPrice(cartItem.getTotalPrice());
        dto.setProductName(cartItem.getProductName());
        dto.setProductPrice(cartItem.getProductPrice());
        return dto;
    }
}
