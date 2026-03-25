import React from 'react';
import { Link } from 'react-router-dom';
import { useCart } from '../context/CartContext';
import './Cart.css';

const Cart = () => {
  const { cartItems, totalAmount, updateCartItem, removeFromCart, loading } = useCart();

  if (loading) {
    return (
      <div className="loading-container">
        <div className="spinner-border text-primary" role="status">
          <span className="visually-hidden">Loading...</span>
        </div>
      </div>
    );
  }

  if (cartItems.length === 0) {
    return (
      <div className="cart-page">
        <div className="container py-5">
          <div className="empty-cart-container text-center">
            <div className="empty-cart-icon">🛒</div>
            <h2 className="mb-3">Your Cart is Empty</h2>
            <p className="text-muted mb-4">
              Looks like you haven't added anything to your cart yet.
            </p>
            <Link to="/products" className="btn btn-primary btn-lg">
              Continue Shopping
            </Link>
          </div>
        </div>
      </div>
    );
  }

  const handleQuantityChange = async (itemId, newQuantity) => {
    if (newQuantity > 0) {
      await updateCartItem(itemId, newQuantity);
    }
  };

  const handleRemoveItem = async (itemId) => {
    if (window.confirm('Are you sure you want to remove this item?')) {
      await removeFromCart(itemId);
    }
  };

  return (
    <div className="cart-page">
      <div className="container py-5">
        <h1 className="mb-4">Shopping Cart</h1>

        <div className="row">
          {/* Cart Items */}
          <div className="col-lg-8 mb-4">
            <div className="cart-items">
              {cartItems.map((item) => (
                <div key={item.id} className="cart-item card mb-3">
                  <div className="card-body">
                    <div className="row align-items-center">
                      {/* Product Info */}
                      <div className="col-md-6">
                        <h5 className="mb-2">{item.productName}</h5>
                        <p className="text-muted mb-2">₹{Math.round(item.productPrice)}</p>
                      </div>

                      {/* Quantity */}
                      <div className="col-md-3">
                        <div className="quantity-controls">
                          <button
                            className="btn btn-sm btn-outline-secondary"
                            onClick={() => handleQuantityChange(item.id, item.quantity - 1)}
                            disabled={item.quantity <= 1}
                          >
                            −
                          </button>
                          <input
                            type="number"
                            className="form-control form-control-sm"
                            value={item.quantity}
                            onChange={(e) =>
                              handleQuantityChange(item.id, parseInt(e.target.value) || 1)
                            }
                            min="1"
                          />
                          <button
                            className="btn btn-sm btn-outline-secondary"
                            onClick={() => handleQuantityChange(item.id, item.quantity + 1)}
                          >
                            +
                          </button>
                        </div>
                      </div>

                      {/* Price and Remove */}
                      <div className="col-md-3">
                        <div className="d-flex align-items-center justify-content-between">
                          <div>
                            <p className="mb-0 fw-bold">
                              ₹{Math.round(item.totalPrice)}
                            </p>
                            <small className="text-muted">
                              Total
                            </small>
                          </div>
                          <button
                            className="btn btn-sm btn-danger"
                            onClick={() => handleRemoveItem(item.id)}
                          >
                            ✕
                          </button>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
              ))}
            </div>
          </div>

          {/* Cart Summary */}
          <div className="col-lg-4">
            <div className="cart-summary card sticky-top" style={{ top: '100px' }}>
              <div className="card-body">
                <h5 className="card-title mb-4">Order Summary</h5>

                <div className="summary-row mb-3">
                  <span>Subtotal</span>
                  <span>₹{Math.round(totalAmount)}</span>
                </div>

                <div className="summary-row mb-3">
                  <span>Shipping</span>
                  <span>₹500</span>
                </div>

                <div className="summary-row mb-3">
                  <span>Tax</span>
                  <span>₹{Math.round(totalAmount * 0.1)}</span>
                </div>

                <hr />

                <div className="summary-row total mb-4">
                  <span>Total</span>
                  <span>₹{Math.round(totalAmount + 500 + totalAmount * 0.1)}</span>
                </div>

                <Link to="/checkout" className="btn btn-primary btn-lg w-100 mb-3">
                  Proceed to Checkout
                </Link>

                <Link to="/products" className="btn btn-outline-secondary w-100">
                  Continue Shopping
                </Link>

                <div className="mt-4">
                  <small className="text-muted">
                    Free shipping on orders over ₹5000
                  </small>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
};

export default Cart;
