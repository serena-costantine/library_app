# Library App Project

A full-stack library management application with Flutter frontend and Node.js backend.

## Project Structure

- `backend/` - Node.js/Express backend server
- `frontend/` - Flutter mobile/web application

## Setup Instructions

### Backend Setup

1. Navigate to the backend directory:
   ```bash
   cd backend
   ```

2. Install dependencies:
   ```bash
   npm install
   ```

3. Create a `.env` file in the backend directory with your configuration:
   ```env
   PORT=5000
   MONGODB_URI=your_mongodb_connection_string
   JWT_SECRET=your_jwt_secret
   EMAIL_USER=your_email_address
   EMAIL_PASSWORD=your_email_password
   ```

4. Start the server:
   ```bash
   node server.js
   ```

### Frontend Setup

1. Navigate to the frontend directory:
   ```bash
   cd frontend
   ```

2. Generate platform-specific folders (first time only):
   ```bash
   flutter create .
   ```

3. Install Flutter dependencies:
   ```bash
   flutter pub get
   ```

4. Run the app:
   ```bash
   flutter run
   ```

> **Note:** Platform-specific folders (android, ios, linux, macos, windows, web) are not included in the repository to keep it lightweight. They will be automatically generated when you run `flutter create .` for the first time.

## Requirements

- Node.js (v14 or higher)
- Flutter SDK (v3.0 or higher)
- MongoDB database

## Features

- User authentication (login/signup)
- Book catalog browsing
- Shopping cart functionality
- Order checkout
- Email notifications
