const transporter = require('../config/email');

exports.checkout = async (req, res) => {
  try {
    const { name, email, phone, address, cart } = req.body;

    if (!name || !email || !phone || !address || !cart || cart.length === 0) {
      return res.status(400).json({ message: 'All fields are required' });
    }

    let cartSummary = '';
    cart.forEach((item, index) => {
      cartSummary += `${index + 1}. ${item.title} x${item.quantity} - $${item.price}\n`;
    });

    const total = cart.reduce(
      (sum, item) => sum + item.price * item.quantity,
      0
    );

    await transporter.sendMail({
      from: process.env.EMAIL_USER,
      to: email,
      subject: 'Your Book Order Confirmation',
      text: `Hello ${name},

Your order has been received:

${cartSummary}
Total: $${total.toFixed(2)}

Shipping Address:
${address}

Thank you for shopping with us!`,
    });

    res.json({ message: 'Order placed successfully, confirmation email sent!' });
  } catch (error) {
    console.error(error);
    res.status(500).json({ message: 'Server error' });
  }
};
