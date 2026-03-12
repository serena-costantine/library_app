const express = require('express');
const router = express.Router();
const transporter = require('../email');
const Order = require('../models/order');
const { protect } = require('../middleware/authMiddleware');

const isValidEmail = (email) => /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);
const isOnlyLetters = (name) => /^[a-zA-Z ]+$/.test(name);

router.post('/', protect, async (req, res) => {
  try {
    const { name, email, phone, address, cart } = req.body;

    //  Logged-in user ID
    const userId = req.user._id;

    if (!name || !isOnlyLetters(name)) {
      return res.status(400).json({ message: 'Full name must contain letters only' });
    }

    if (!email || !isValidEmail(email)) {
      return res.status(400).json({ message: 'Invalid email format' });
    }

    if (!phone || !/^\d{8}$/.test(phone)) {
      return res.status(400).json({ message: 'Phone number must be exactly 8 digits' });
    }

    if (!address || address.trim() === '') {
      return res.status(400).json({ message: 'Address is required' });
    }

    if (!Array.isArray(cart) || cart.length === 0) {
      return res.status(400).json({ message: 'Cart cannot be empty' });
    }

    for (const item of cart) {
      if (
        !item.title ||
        typeof item.price !== 'number' ||
        typeof item.quantity !== 'number' ||
        item.quantity < 1
      ) {
        return res.status(400).json({ message: 'Invalid cart item' });
      }
    }

    const total = cart.reduce(
      (sum, item) => sum + item.price * item.quantity,
      0
    );

    const order = await Order.create({
      user: userId, 
      name,
      email,
      phone,
      address,
      cart,
      total,
    });

    let cartSummary = '';
    cart.forEach((item, index) => {
      cartSummary += `${index + 1}. ${item.title} x${item.quantity} - $${item.price}\n`;
    });

    await transporter.sendMail({
      from: `"Library Book" <${process.env.EMAIL_USER}>`,
      to: email,
      subject: 'Your Book Order Confirmation',
      html: `
        <div style="font-family: Arial, sans-serif; background:#f9f9f9; padding:20px;">
          <div style="max-width:600px; margin:auto; background:#ffffff; padding:20px; border-radius:8px;">
            
            <h2 style="color:#6B4226; text-align:center;">
              📚 Book Order Confirmation
            </h2>

            <p>Hello <strong>${name}</strong>,</p>

            <p>Your order has been <strong>successfully received</strong>.</p>

            <p><strong>Order ID:</strong> ${order._id}</p>

            <hr/>

            <h3 style="color:#6B4226;">🛒 Order Summary</h3>
            <pre style="background:#f4f4f4; padding:10px; border-radius:4px;">
${cartSummary}
            </pre>

            <p style="font-size:16px;">
              <strong>Total:</strong> $${total.toFixed(2)}
            </p>

            <h3 style="color:#6B4226;">📍 Delivery Address</h3>
            <p>${address}</p>

            <hr/>

            <p style="text-align:center; color:#777;">
              Thank you for shopping with us! 💙
            </p>

          </div>
        </div>
      `,
    });

    res.status(201).json({
      message: 'Order placed successfully',
      orderId: order._id,
    });

  } catch (err) {
    console.error(err);
    res.status(500).json({ message: 'Something went wrong' });
  }
});

module.exports = router;
