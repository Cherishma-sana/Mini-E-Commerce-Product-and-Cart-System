import axios from 'axios';

// Create API instance with base URL
const API = axios.create({
  baseURL: 'http://localhost:8080/api',
  headers: {
    'Content-Type': 'application/json',
  },
});

// Product endpoints
export const productAPI = {
  getAll: () => API.get('/products?size=100&sortBy=name&direction=ASC'),
  getById: (id) => API.get(`/products/${id}`),
  create: (product) => API.post('/products', product),
  update: (id, product) => API.put(`/products/${id}`, product),
  delete: (id) => API.delete(`/products/${id}`),
};

// Cart endpoints
export const cartAPI = {
  getCart: () => API.get('/cart'),
  addItem: (cartItem) => API.post('/cart/add', cartItem),
  updateItem: (itemId, quantity) => API.put('/cart/update', { id: itemId, quantity }),
  removeItem: (itemId) => API.delete(`/cart/remove/${itemId}`),
  clearCart: () => API.delete('/cart/clear'),
};

export default API;
