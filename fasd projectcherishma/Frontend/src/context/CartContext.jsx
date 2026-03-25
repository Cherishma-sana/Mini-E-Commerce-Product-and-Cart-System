import React, { createContext, useState, useContext, useEffect } from 'react';
import { cartAPI } from '../services/api';

const CartContext = createContext();

export const CartProvider = ({ children }) => {
  const [cart, setCart] = useState(null);
  const [cartItems, setCartItems] = useState([]);
  const [totalAmount, setTotalAmount] = useState(0);
  const [itemCount, setItemCount] = useState(0);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState(null);

  // Fetch cart on mount
  useEffect(() => {
    fetchCart();
  }, []);

  const fetchCart = async () => {
    try {
      setLoading(true);
      const response = await cartAPI.getCart();
      const cartData = response.data.data;
      setCart(cartData);
      setCartItems(cartData.cartItems || []);
      setTotalAmount(cartData.totalAmount || 0);
      setItemCount((cartData.cartItems || []).length);
      setError(null);
    } catch (err) {
      setError(err.message);
      console.error('Error fetching cart:', err);
    } finally {
      setLoading(false);
    }
  };

  const addToCart = async (productId, quantity) => {
    try {
      setLoading(true);
      const response = await cartAPI.addItem({ productId, quantity });
      const updatedCart = response.data.data;
      setCart(updatedCart);
      setCartItems(updatedCart.cartItems || []);
      setTotalAmount(updatedCart.totalAmount || 0);
      setItemCount((updatedCart.cartItems || []).length);
      setError(null);
      return { success: true, message: 'Item added to cart!' };
    } catch (err) {
      setError(err.response?.data?.message || 'Failed to add item');
      return { success: false, message: err.response?.data?.message || 'Failed to add item' };
    } finally {
      setLoading(false);
    }
  };

  const updateCartItem = async (itemId, quantity) => {
    try {
      setLoading(true);
      const response = await cartAPI.updateItem(itemId, quantity);
      const updatedCart = response.data.data;
      setCart(updatedCart);
      setCartItems(updatedCart.cartItems || []);
      setTotalAmount(updatedCart.totalAmount || 0);
      setError(null);
      return { success: true };
    } catch (err) {
      setError(err.message);
      return { success: false };
    } finally {
      setLoading(false);
    }
  };

  const removeFromCart = async (itemId) => {
    try {
      setLoading(true);
      const response = await cartAPI.removeItem(itemId);
      const updatedCart = response.data.data;
      setCart(updatedCart);
      setCartItems(updatedCart.cartItems || []);
      setTotalAmount(updatedCart.totalAmount || 0);
      setItemCount((updatedCart.cartItems || []).length);
      setError(null);
      return { success: true };
    } catch (err) {
      setError(err.message);
      return { success: false };
    } finally {
      setLoading(false);
    }
  };

  const clearCart = async () => {
    try {
      setLoading(true);
      const response = await cartAPI.clearCart();
      const clearedCart = response.data.data;
      setCart(clearedCart);
      setCartItems([]);
      setTotalAmount(0);
      setItemCount(0);
      setError(null);
      return { success: true };
    } catch (err) {
      setError(err.message);
      return { success: false };
    } finally {
      setLoading(false);
    }
  };

  const value = {
    cart,
    cartItems,
    totalAmount,
    itemCount,
    loading,
    error,
    addToCart,
    updateCartItem,
    removeFromCart,
    clearCart,
    fetchCart,
  };

  return <CartContext.Provider value={value}>{children}</CartContext.Provider>;
};

export const useCart = () => {
  const context = useContext(CartContext);
  if (!context) {
    throw new Error('useCart must be used within CartProvider');
  }
  return context;
};
