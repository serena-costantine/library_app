const mongoose = require('mongoose');

const BookSchema = new mongoose.Schema({
  title: {
    type: String,
    required: true,
    trim: true
  },
  genre: {
    type: String,
    required: true
  },
  pages: {
    type: Number,
    required: true
  },
  price: {
    type: Number,
    required: true
  },
  coverUrl: {
    type: String
  },
  available: {
    type: Boolean,
    default: true
  },
  publishedDate: {
    type: Date,
    default: Date.now
  }
}, { timestamps: true });

module.exports = mongoose.model('Book', BookSchema);
