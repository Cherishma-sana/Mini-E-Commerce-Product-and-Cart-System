import React, { useState, useEffect } from 'react';
import { useParams, Link } from 'react-router-dom';
import { productAPI } from '../services/api';
import { useCart } from '../context/CartContext';
import './ProductDetail.css';

const categoryFallbackImage = {
  Electronics: 'https://images.unsplash.com/photo-1498049794561-7780e7231661?auto=format&fit=crop&w=900&q=80',
  Sports: 'https://images.unsplash.com/photo-1517649763962-0c623066013b?auto=format&fit=crop&w=900&q=80',
  Fashion: 'https://images.unsplash.com/photo-1445205170230-053b83016050?auto=format&fit=crop&w=900&q=80',
  Home: 'https://images.unsplash.com/photo-1484101403633-562f891dc89a?auto=format&fit=crop&w=900&q=80',
  Accessories: 'https://images.unsplash.com/photo-1512436991641-6745cdb1723f?auto=format&fit=crop&w=900&q=80',
};

const ProductDetail = () => {
  const { id } = useParams();
  const { addToCart } = useCart();
  const [product, setProduct] = useState(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);
  const [quantity, setQuantity] = useState(1);
  const [isAdding, setIsAdding] = useState(false);

  useEffect(() => {
    fetchProductDetails();
  }, [id]);

  const fetchProductDetails = async () => {
    try {
      setLoading(true);
      const response = await productAPI.getById(id);
      setProduct(response.data.data);
      setError(null);
    } catch (err) {
      setError('Failed to load product details');
      console.error(err);
    } finally {
      setLoading(false);
    }
  };

  const handleAddToCart = async () => {
    setIsAdding(true);
    try {
      const result = await addToCart(product.id, quantity);
      if (result.success) {
        alert('Product added to cart successfully!');
        setQuantity(1);
      } else {
        alert(result.message);
      }
    } catch (error) {
      alert('Error adding to cart');
    } finally {
      setIsAdding(false);
    }
  };

  if (loading) {
    return (
      <div className="loading-container">
        <div className="spinner-border text-primary" role="status">
          <span className="visually-hidden">Loading...</span>
        </div>
      </div>
    );
  }

  if (error || !product) {
    return (
      <div className="container py-5">
        <div className="alert alert-danger" role="alert">
          {error || 'Product not found'}
        </div>
        <Link to="/products" className="btn btn-primary">
          Back to Products
        </Link>
      </div>
    );
  }

  const isOutOfStock = product.stock <= 0;
  const fallbackImage = categoryFallbackImage[product.category] || categoryFallbackImage.Accessories;
  const productImage = product.imageUrl && product.imageUrl.trim() !== '' ? product.imageUrl : fallbackImage;

  return (
    <div className="product-detail-page">
      <div className="container py-5">
        {/* Breadcrumb */}
        <nav aria-label="breadcrumb" className="mb-4">
          <ol className="breadcrumb">
            <li className="breadcrumb-item">
              <Link to="/">Home</Link>
            </li>
            <li className="breadcrumb-item">
              <Link to="/products">Products</Link>
            </li>
            <li className="breadcrumb-item active" aria-current="page">
              {product.name}
            </li>
          </ol>
        </nav>

        <div className="row">
          {/* Product Image */}
          <div className="col-lg-5 mb-4">
            <div className="product-image-container">
              <img
                src={productImage}
                alt={product.name}
                className="img-fluid"
                onError={(e) => {
                  e.currentTarget.onerror = null;
                  e.currentTarget.src = fallbackImage;
                }}
              />
              {isOutOfStock && (
                <div className="stock-overlay">
                  <span>Out of Stock</span>
                </div>
              )}
            </div>
          </div>

          {/* Product Info */}
          <div className="col-lg-7">
            <h1 className="product-title mb-3">{product.name}</h1>

            {/* Rating Placeholder */}
            <div className="mb-3">
              <span className="badge bg-warning text-dark me-2">⭐ 4.5/5</span>
              <span className="text-muted">(156 reviews)</span>
            </div>

            {/* Price */}
            <div className="price-section mb-4">
              <h2 className="product-price">₹{Math.round(product.price)}</h2>
              <p className="text-muted">
                <strong>Category:</strong> {product.category}
              </p>
            </div>

            {/* Stock Status */}
            <div className="stock-section mb-4">
              <p className={`mb-0 ${isOutOfStock ? 'text-danger' : 'text-success'}`}>
                <strong>
                  {isOutOfStock
                    ? '❌ Out of Stock'
                    : `✅ In Stock (${product.stock} available)`}
                </strong>
              </p>
            </div>

            {/* Description */}
            <div className="description-section mb-4">
              <h5>About this product</h5>
              <p className="text-muted">{product.description}</p>
            </div>

            {/* Features */}
            <div className="features-section mb-4">
              <h5>Key Features</h5>
              <ul className="list-unstyled">
                <li>✓ Premium quality materials</li>
                <li>✓ Durable and long-lasting</li>
                <li>✓ Eco-friendly packaging</li>
                <li>✓ 12-month warranty</li>
                <li>✓ Free shipping on orders over ₹5000</li>
              </ul>
            </div>

            {/* Add to Cart Section */}
            {!isOutOfStock && (
              <div className="add-to-cart-section">
                <div className="quantity-selector mb-3">
                  <label className="mb-2">Quantity:</label>
                  <div className="quantity-controls">
                    <button
                      className="btn btn-outline-secondary"
                      onClick={() => setQuantity(Math.max(1, quantity - 1))}
                      disabled={quantity <= 1}
                    >
                      −
                    </button>
                    <input
                      type="number"
                      className="form-control"
                      value={quantity}
                      onChange={(e) =>
                        setQuantity(Math.max(1, parseInt(e.target.value) || 1))
                      }
                    />
                    <button
                      className="btn btn-outline-secondary"
                      onClick={() => setQuantity(quantity + 1)}
                    >
                      +
                    </button>
                  </div>
                </div>

                <button
                  className="btn btn-primary btn-lg w-100 mb-3"
                  onClick={handleAddToCart}
                  disabled={isAdding}
                >
                  {isAdding ? 'Adding to cart...' : 'Add to Cart'}
                </button>

                <button className="btn btn-outline-secondary btn-lg w-100">
                  ❤️ Add to Wishlist
                </button>
              </div>
            )}

            {/* Back to Products */}
            <div className="mt-4">
              <Link to="/products" className="btn btn-outline-primary">
                ← Back to Products
              </Link>
            </div>
          </div>
        </div>

        {/* Related Products Section */}
        <div className="related-products mt-5 pt-5">
          <h3 className="mb-4">Related Products</h3>
          <div className="alert alert-info">
            <p className="mb-0">More related products will be displayed here.</p>
          </div>
        </div>
      </div>
    </div>
  );
};

export default ProductDetail;
