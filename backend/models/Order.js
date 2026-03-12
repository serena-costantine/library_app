const mongoose = require('mongoose');

const orderSchema = new mongoose.Schema({
  user: {
  type: mongoose.Schema.Types.ObjectId,
  ref: 'User',
  required: true,
  },
  name: { type: String, required: true },
  email: { type: String, required: true },
  phone: { type: String, required: true },
  address: { type: String, required: true },
  cart: [
    {
      title: String,
      price: Number,
      quantity: Number,
    },
  ],
  total: { type: Number, required: true },
  createdAt: {
    type: Date,
    default: () => {
      const now = new Date();
      const offsetHours = 2; 
      return new Date(now.getTime() + offsetHours * 60 * 60 * 1000);
    },
  },
});

module.exports = mongoose.model('Order', orderSchema);
