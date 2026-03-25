import React, { useState } from 'react';
import { Link } from 'react-router-dom';
import { useNavigate } from 'react-router-dom';
import { useCart } from '../context/CartContext';
import './ProductCard.css';

const categoryFallbackImage = {
  Electronics: 'https://images.unsplash.com/photo-1498049794561-7780e7231661?auto=format&fit=crop&w=900&q=80',
  Sports: 'https://images.unsplash.com/photo-1517649763962-0c623066013b?auto=format&fit=crop&w=900&q=80',
  Fashion: 'https://images.unsplash.com/photo-1445205170230-053b83016050?auto=format&fit=crop&w=900&q=80',
  Home: 'https://images.unsplash.com/photo-1484101403633-562f891dc89a?auto=format&fit=crop&w=900&q=80',
  Accessories: 'https://images.unsplash.com/photo-1512436991641-6745cdb1723f?auto=format&fit=crop&w=900&q=80',
};

const ProductCard = ({ product }) => {
  const navigate = useNavigate();
  const { addToCart } = useCart();
  const [quantity, setQuantity] = useState(1);
  const [isAdding, setIsAdding] = useState(false);

  const rating = (((product.id || 1) % 10) * 0.1 + 4).toFixed(1);
  const reviewCount = 80 + ((product.id || 1) % 140);

  const shortDescription = product.description
    ? `${product.description.substring(0, 80)}${product.description.length > 80 ? '...' : ''}`
    : 'High-quality product from our premium catalog.';

  const handleAddToCart = async () => {
    setIsAdding(true);
    try {
      const result = await addToCart(product.id, quantity);
      if (result.success) {
        alert('Product added to cart!');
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

  const handleBuyNow = async () => {
    setIsAdding(true);
    try {
      const result = await addToCart(product.id, 1);
      if (result.success) {
        navigate('/cart');
      } else {
        alert(result.message);
      }
    } catch (error) {
      alert('Error processing purchase');
    } finally {
      setIsAdding(false);
    }
  };

  const isOutOfStock = product.stock <= 0;
  const fallbackImage = categoryFallbackImage[product.category] || categoryFallbackImage.Accessories;
  const productImage = product.imageUrl && product.imageUrl.trim() !== '' ? product.imageUrl : fallbackImage;

  return (
    <div className="product-card card h-100 shadow-sm">
      <div className="product-image-container">
        <img
          src={productImage}
          className="card-img-top"
          alt={product.name}
          onError={(e) => {
            e.currentTarget.onerror = null;
            e.currentTarget.src = fallbackImage;
          }}
        />
        {isOutOfStock && <div className="stock-badge">Out of Stock</div>}
        <div className="category-badge">{product.category}</div>
      </div>

      <div className="card-body d-flex flex-column">
        <h5 className="card-title product-name">{product.name}</h5>

        <div className="rating-row mb-2">
          <span className="rating-stars">{'★'.repeat(5)}</span>
          <span className="rating-text">{rating} ({reviewCount} reviews)</span>
        </div>
        
        <p className="card-text text-muted product-description">
          {shortDescription}
        </p>

        <div className="price-container mb-3">
          <span className="product-price">₹{Math.round(product.price)}</span>
          <span className="stock-info text-muted ms-2">
            Stock: {product.stock}
          </span>
        </div>

        <div className="mt-auto">
          <Link
            to={`/product/${product.id}`}
            className="btn btn-outline-primary btn-sm mb-2 w-100"
          >
            View Details
          </Link>

          <div className="quantity-container mb-2">
            <button
              className="btn btn-sm btn-light"
              onClick={() => setQuantity(Math.max(1, quantity - 1))}
              disabled={isOutOfStock}
            >
              −
            </button>
            <input
              type="number"
              className="form-control form-control-sm"
              value={quantity}
              onChange={(e) => setQuantity(Math.max(1, parseInt(e.target.value) || 1))}
              disabled={isOutOfStock}
            />
            <button
              className="btn btn-sm btn-light"
              onClick={() => setQuantity(quantity + 1)}
              disabled={isOutOfStock}
            >
              +
            </button>
          </div>

          <button
            className="btn btn-primary btn-sm w-100"
            onClick={handleAddToCart}
            disabled={isOutOfStock || isAdding}
          >
            {isAdding ? 'Adding...' : isOutOfStock ? 'Out of Stock' : 'Add to Cart'}
          </button>

          {!isOutOfStock && (
            <button
              className="btn btn-success btn-sm w-100 mt-2"
              onClick={handleBuyNow}
              disabled={isAdding}
            >
              Buy Now
            </button>
          )}
        </div>
      </div>
    </div>
  );
};

export default ProductCard;
