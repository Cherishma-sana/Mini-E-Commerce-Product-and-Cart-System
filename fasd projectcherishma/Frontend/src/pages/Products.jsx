import React, { useState, useEffect } from 'react';
import { productAPI } from '../services/api';
import ProductCard from '../components/ProductCard';
import './Products.css';

const Products = () => {
  const [products, setProducts] = useState([]);
  const [filteredProducts, setFilteredProducts] = useState([]);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState(null);
  const [selectedCategory, setSelectedCategory] = useState('All');
  const [sortBy, setSortBy] = useState('name');
  const [searchTerm, setSearchTerm] = useState('');
  const [maxPrice, setMaxPrice] = useState(5000);
  const [currentPage, setCurrentPage] = useState(1);
  const itemsPerPage = 12;

  const categories = ['All', 'Electronics', 'Sports', 'Fashion', 'Home', 'Accessories'];

  // Fetch products on component mount
  useEffect(() => {
    fetchProducts();
  }, []);

  // Filter and sort products whenever dependencies change
  useEffect(() => {
    filterAndSortProducts();
  }, [products, selectedCategory, sortBy, searchTerm, maxPrice]);

  const fetchProducts = async () => {
    try {
      setLoading(true);
      const response = await productAPI.getAll();
      setProducts(response.data.data || []);
      setError(null);
    } catch (err) {
      setError('Failed to fetch products');
      console.error(err);
    } finally {
      setLoading(false);
    }
  };

  const filterAndSortProducts = () => {
    let result = [...products];

    // Filter by category
    if (selectedCategory !== 'All') {
      result = result.filter((p) => p.category === selectedCategory);
    }

    // Search filter
    if (searchTerm) {
      result = result.filter(
        (p) =>
          p.name.toLowerCase().includes(searchTerm.toLowerCase()) ||
          p.description.toLowerCase().includes(searchTerm.toLowerCase())
      );
    }

    // Price filter
    result = result.filter((p) => p.price <= maxPrice);

    // Sort
    switch (sortBy) {
      case 'price-low':
        result.sort((a, b) => a.price - b.price);
        break;
      case 'price-high':
        result.sort((a, b) => b.price - a.price);
        break;
      case 'name':
        result.sort((a, b) => a.name.localeCompare(b.name));
        break;
      default:
        break;
    }

    setFilteredProducts(result);
    setCurrentPage(1);
  };

  // Pagination
  const totalPages = Math.ceil(filteredProducts.length / itemsPerPage);
  const startIndex = (currentPage - 1) * itemsPerPage;
  const paginatedProducts = filteredProducts.slice(
    startIndex,
    startIndex + itemsPerPage
  );

  if (loading) {
    return (
      <div className="loading-container">
        <div className="spinner-border text-primary" role="status">
          <span className="visually-hidden">Loading...</span>
        </div>
      </div>
    );
  }

  return (
    <div className="products-page">
      <div className="container py-5">
        {/* Page Header */}
        <div className="page-header mb-5">
          <h1>Shop Products</h1>
          <p className="text-muted">Discover our wide range of quality products</p>
        </div>

        <div className="row">
          {/* Sidebar - Filters */}
          <div className="col-lg-3 mb-4">
            <div className="filters-panel">
              <h5 className="mb-4">Filters</h5>

              {/* Search */}
              <div className="filter-group mb-4">
                <label className="form-label">Search</label>
                <input
                  type="text"
                  className="form-control"
                  placeholder="Search products..."
                  value={searchTerm}
                  onChange={(e) => setSearchTerm(e.target.value)}
                />
              </div>

              {/* Category Filter */}
              <div className="filter-group mb-4">
                <label className="form-label">Category</label>
                <div className="category-filters">
                  {categories.map((cat) => (
                    <div key={cat} className="form-check">
                      <input
                        className="form-check-input"
                        type="radio"
                        name="category"
                        id={cat}
                        value={cat}
                        checked={selectedCategory === cat}
                        onChange={(e) => setSelectedCategory(e.target.value)}
                      />
                      <label className="form-check-label" htmlFor={cat}>
                        {cat}
                      </label>
                    </div>
                  ))}
                </div>
              </div>

              {/* Price Filter */}
              <div className="filter-group mb-4">
                <label className="form-label">
                  Max Price: <span className="text-primary fw-bold">₹{maxPrice}</span>
                </label>
                <input
                  type="range"
                  className="form-range"
                  min="0"
                  max="20000"
                  step="500"
                  value={maxPrice}
                  onChange={(e) => setMaxPrice(Number(e.target.value))}
                />
                <div className="d-flex justify-content-between mt-2 small text-muted">
                  <span>₹0</span>
                  <span>₹20000</span>
                </div>
              </div>

              {/* Sort */}
              <div className="filter-group mb-4">
                <label className="form-label">Sort By</label>
                <select
                  className="form-select"
                  value={sortBy}
                  onChange={(e) => setSortBy(e.target.value)}
                >
                  <option value="name">Name (A-Z)</option>
                  <option value="price-low">Price (Low to High)</option>
                  <option value="price-high">Price (High to Low)</option>
                </select>
              </div>

              {/* Reset Filters */}
              <div className="filter-group">
                <button
                  className="btn btn-outline-secondary w-100"
                  onClick={() => {
                    setSelectedCategory('All');
                    setSortBy('name');
                    setSearchTerm('');
                    setMaxPrice(5000);
                  }}
                >
                  Reset Filters
                </button>
              </div>
            </div>
          </div>

          {/* Products Grid */}
          <div className="col-lg-9">
            {error && (
              <div className="alert alert-danger" role="alert">
                {error}
              </div>
            )}

            {filteredProducts.length === 0 ? (
              <div className="alert alert-info" role="alert">
                No products found matching your criteria.
              </div>
            ) : (
              <>
                <div className="products-info mb-4">
                  <p className="text-muted">
                    Showing {startIndex + 1}-{Math.min(startIndex + itemsPerPage, filteredProducts.length)} of{' '}
                    {filteredProducts.length} products
                  </p>
                </div>

                {/* Products Grid */}
                <div className="row g-4 mb-5">
                  {paginatedProducts.map((product) => (
                    <div key={product.id} className="col-md-6 col-lg-4">
                      <ProductCard product={product} />
                    </div>
                  ))}
                </div>

                {/* Pagination */}
                {totalPages > 1 && (
                  <nav aria-label="Page navigation">
                    <ul className="pagination justify-content-center">
                      <li className={`page-item ${currentPage === 1 ? 'disabled' : ''}`}>
                        <button
                          className="page-link"
                          onClick={() => setCurrentPage(Math.max(1, currentPage - 1))}
                        >
                          Previous
                        </button>
                      </li>

                      {Array.from({ length: totalPages }, (_, i) => i + 1).map((page) => (
                        <li
                          key={page}
                          className={`page-item ${currentPage === page ? 'active' : ''}`}
                        >
                          <button
                            className="page-link"
                            onClick={() => setCurrentPage(page)}
                          >
                            {page}
                          </button>
                        </li>
                      ))}

                      <li className={`page-item ${currentPage === totalPages ? 'disabled' : ''}`}>
                        <button
                          className="page-link"
                          onClick={() => setCurrentPage(Math.min(totalPages, currentPage + 1))}
                        >
                          Next
                        </button>
                      </li>
                    </ul>
                  </nav>
                )}
              </>
            )}
          </div>
        </div>
      </div>
    </div>
  );
};

export default Products;
