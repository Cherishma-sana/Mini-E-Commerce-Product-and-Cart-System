import React from 'react';
import './Footer.css';

const Footer = () => {
  return (
    <footer className="bg-dark text-white mt-5 py-5">
      <div className="container">
        <div className="row">
          <div className="col-md-4 mb-4">
            <h5 className="mb-3">E-Commerce Store</h5>
            <p className="text-muted">
              Your one-stop shop for quality products at unbeatable prices. Shop with confidence and enjoy fast delivery.
            </p>
          </div>
          
          <div className="col-md-4 mb-4">
            <h5 className="mb-3">Quick Links</h5>
            <ul className="list-unstyled">
              <li><a href="#" className="text-muted text-decoration-none">About Us</a></li>
              <li><a href="#" className="text-muted text-decoration-none">Contact Us</a></li>
              <li><a href="#" className="text-muted text-decoration-none">Privacy Policy</a></li>
              <li><a href="#" className="text-muted text-decoration-none">Terms & Conditions</a></li>
            </ul>
          </div>
          
          <div className="col-md-4 mb-4">
            <h5 className="mb-3">Customer Care</h5>
            <p className="text-muted">
              <strong>Email:</strong> support@ecommerce.com<br/>
              <strong>Phone:</strong> +1-800-123-4567<br/>
              <strong>Hours:</strong> Mon-Fri 9AM-6PM
            </p>
          </div>
        </div>
        
        <hr className="bg-secondary"/>
        
        <div className="row">
          <div className="col-md-6">
            <p className="text-muted mb-0">&copy; 2024 E-Commerce Store. All rights reserved.</p>
          </div>
          <div className="col-md-6 text-md-end">
            <div className="social-links">
              <a href="#" className="text-muted me-3">Facebook</a>
              <a href="#" className="text-muted me-3">Twitter</a>
              <a href="#" className="text-muted">Instagram</a>
            </div>
          </div>
        </div>
      </div>
    </footer>
  );
};

export default Footer;
