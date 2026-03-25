import React, { useState } from 'react';
import { Link, useNavigate } from 'react-router-dom';
import { useCart } from '../context/CartContext';
import './Checkout.css';

const Checkout = () => {
  const navigate = useNavigate();
  const { cartItems, totalAmount, clearCart } = useCart();
  const [isPlacingOrder, setIsPlacingOrder] = useState(false);
  const [formData, setFormData] = useState({
    fullName: '',
    phone: '',
    address: '',
    city: '',
    pincode: '',
    paymentMethod: 'cod',
  });

  const shipping = totalAmount > 5000 ? 0 : 500;
  const tax = totalAmount * 0.1;
  const grandTotal = totalAmount + shipping + tax;

  const handleChange = (e) => {
    setFormData((prev) => ({ ...prev, [e.target.name]: e.target.value }));
  };

  const handlePlaceOrder = async (e) => {
    e.preventDefault();

    if (cartItems.length === 0) {
      alert('Your cart is empty. Please add products before checkout.');
      navigate('/products');
      return;
    }

    setIsPlacingOrder(true);
    try {
      const result = await clearCart();
      if (result.success) {
        alert('Order placed successfully. Thank you for shopping with us!');
        navigate('/products');
      } else {
        alert('Unable to place order. Please try again.');
      }
    } catch (error) {
      alert('Checkout failed. Please try again.');
    } finally {
      setIsPlacingOrder(false);
    }
  };

  return (
    <div className="checkout-page">
      <div className="container py-5">
        <div className="d-flex justify-content-between align-items-center mb-4">
          <h1 className="mb-0">Checkout</h1>
          <Link to="/cart" className="btn btn-outline-secondary">Back to Cart</Link>
        </div>

        <div className="row g-4">
          <div className="col-lg-8">
            <form className="checkout-form card" onSubmit={handlePlaceOrder}>
              <div className="card-body p-4">
                <h5 className="mb-3">Shipping Details</h5>
                <div className="row g-3 mb-3">
                  <div className="col-md-6">
                    <label className="form-label">Full Name</label>
                    <input name="fullName" required className="form-control" value={formData.fullName} onChange={handleChange} />
                  </div>
                  <div className="col-md-6">
                    <label className="form-label">Phone</label>
                    <input name="phone" required className="form-control" value={formData.phone} onChange={handleChange} />
                  </div>
                  <div className="col-12">
                    <label className="form-label">Address</label>
                    <textarea name="address" required className="form-control" rows="3" value={formData.address} onChange={handleChange} />
                  </div>
                  <div className="col-md-6">
                    <label className="form-label">City</label>
                    <input name="city" required className="form-control" value={formData.city} onChange={handleChange} />
                  </div>
                  <div className="col-md-6">
                    <label className="form-label">Pincode</label>
                    <input name="pincode" required className="form-control" value={formData.pincode} onChange={handleChange} />
                  </div>
                </div>

                <h5 className="mb-3">Payment Method</h5>
                <div className="payment-options mb-4">
                  <label className="payment-option">
                    <input type="radio" name="paymentMethod" value="cod" checked={formData.paymentMethod === 'cod'} onChange={handleChange} />
                    <span>Cash on Delivery</span>
                  </label>
                  <label className="payment-option">
                    <input type="radio" name="paymentMethod" value="card" checked={formData.paymentMethod === 'card'} onChange={handleChange} />
                    <span>Card Payment</span>
                  </label>
                  <label className="payment-option">
                    <input type="radio" name="paymentMethod" value="upi" checked={formData.paymentMethod === 'upi'} onChange={handleChange} />
                    <span>UPI</span>
                  </label>
                </div>

                <button type="submit" className="btn btn-success btn-lg w-100" disabled={isPlacingOrder}>
                  {isPlacingOrder ? 'Placing Order...' : 'Place Order'}
                </button>
              </div>
            </form>
          </div>

          <div className="col-lg-4">
            <div className="order-summary card">
              <div className="card-body p-4">
                <h5 className="mb-3">Order Summary</h5>
                <div className="summary-line"><span>Items</span><span>{cartItems.length}</span></div>
                <div className="summary-line"><span>Subtotal</span><span>₹{Math.round(totalAmount)}</span></div>
                <div className="summary-line"><span>Shipping</span><span>{shipping === 0 ? 'Free' : `₹${shipping}`}</span></div>
                <div className="summary-line"><span>Tax</span><span>₹{Math.round(tax)}</span></div>
                <hr />
                <div className="summary-line total"><span>Total</span><span>₹{Math.round(grandTotal)}</span></div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
};

export default Checkout;
