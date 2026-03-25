import React from 'react';
import { Link } from 'react-router-dom';
import './Home.css';

const Home = () => {
  return (
    <div className="home-page">
      {/* Hero Section */}
      <section className="hero-section">
        <div className="hero-content">
          <h1 className="hero-title">Welcome to E-Commerce Store</h1>
          <p className="hero-subtitle">
            Discover amazing products at unbeatable prices. Free shipping on orders over ₹5000!
          </p>
          <Link to="/products" className="btn btn-primary btn-lg hero-btn">
            Shop Now
          </Link>
        </div>
      </section>

      {/* Features Section */}
      <section className="features-section py-5">
        <div className="container">
          <div className="row">
            <div className="col-md-4 feature-card">
              <div className="feature-icon">🚚</div>
              <h4>Fast Shipping</h4>
              <p>Get your products delivered quickly and safely.</p>
            </div>
            
            <div className="col-md-4 feature-card">
              <div className="feature-icon">🔒</div>
              <h4>Secure Payment</h4>
              <p>Your payment information is always safe with us.</p>
            </div>
            
            <div className="col-md-4 feature-card">
              <div className="feature-icon">↩️</div>
              <h4>Easy Returns</h4>
              <p>Not satisfied? Return within 30 days hassle-free.</p>
            </div>
          </div>
        </div>
      </section>

      {/* Categories Section */}
      <section className="categories-section py-5 bg-light">
        <div className="container">
          <h2 className="text-center mb-5">Shop by Category</h2>
          <div className="row">
            <div className="col-md-4 col-lg mb-3">
              <div className="category-card category-electronics">
                <h5>Electronics</h5>
              </div>
            </div>
            
            <div className="col-md-4 col-lg mb-3">
              <div className="category-card category-sports">
                <h5>Sports</h5>
              </div>
            </div>
            
            <div className="col-md-4 col-lg mb-3">
              <div className="category-card category-fashion">
                <h5>Fashion</h5>
              </div>
            </div>
            
            <div className="col-md-6 col-lg mb-3">
              <div className="category-card category-home">
                <h5>Home</h5>
              </div>
            </div>

            <div className="col-md-6 col-lg mb-3">
              <div className="category-card category-accessories">
                <h5>Accessories</h5>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* CTA Section */}
      <section className="cta-section bg-primary text-white py-5">
        <div className="container text-center">
          <h2 className="mb-3">Ready to Start Shopping?</h2>
          <p className="mb-4">Browse our wide selection of quality products</p>
          <Link to="/products" className="btn btn-light btn-lg">
            Explore Products
          </Link>
        </div>
      </section>
    </div>
  );
};

export default Home;
