<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Amazon | Order Status</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: Arial, Helvetica, sans-serif;
    }

    body {
        background-color: #eaeded;
        min-height: 100vh;
        color: #111;
    }

    /* Header */
    .header {
        background-color: #131921;
        color: white;
        padding: 16px 8%;
        display: flex;
        align-items: center;
        justify-content: space-between;
    }

    .logo {
        font-size: 27px;
        font-weight: bold;
        letter-spacing: -1px;
    }

    .logo span {
        color: #ff9900;
    }

    .header-text {
        font-size: 14px;
        color: #ddd;
    }

    /* Main Section */
    .main-container {
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 70px 20px;
    }

    .order-card {
        background-color: white;
        width: 100%;
        max-width: 480px;
        padding: 35px;
        border-radius: 8px;
        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.12);
    }

    .order-card h2 {
        font-size: 25px;
        margin-bottom: 10px;
        color: #111;
    }

    .subtitle {
        color: #565959;
        font-size: 14px;
        line-height: 1.6;
        margin-bottom: 28px;
    }

    /* Form */
    .form-group {
        margin-bottom: 20px;
    }

    .form-group label {
        display: block;
        font-size: 14px;
        font-weight: bold;
        margin-bottom: 9px;
    }

    .form-group input {
        width: 100%;
        padding: 13px;
        border: 1px solid #888c8c;
        border-radius: 4px;
        font-size: 15px;
        outline: none;
    }

    .form-group input:focus {
        border-color: #007185;
        box-shadow: 0 0 4px rgba(0, 113, 133, 0.4);
    }

    /* Button */
    .submit-btn {
        width: 100%;
        padding: 13px;
        background-color: #ffd814;
        border: 1px solid #fcd200;
        border-radius: 25px;
        font-size: 15px;
        font-weight: bold;
        cursor: pointer;
        color: #111;
        transition: background-color 0.2s;
    }

    .submit-btn:hover {
        background-color: #f7ca00;
    }

    .help-text {
        margin-top: 22px;
        font-size: 12px;
        color: #565959;
        line-height: 1.6;
    }

    /* Footer */
    .footer {
        text-align: center;
        padding: 20px;
        font-size: 12px;
        color: #565959;
        border-top: 1px solid #ddd;
    }

    @media (max-width: 500px) {
        .header {
            padding: 16px 5%;
        }

        .header-text {
            font-size: 12px;
        }

        .order-card {
            padding: 25px 20px;
        }

        .main-container {
            padding: 40px 15px;
        }
    }
</style>

</head>

<body>

    <!-- Header -->
    <header class="header">
        <div class="logo">amazon<span>.</span></div>
        <div class="header-text">Your Orders</div>
    </header>

    <!-- Main Content -->
    <main class="main-container">

        <section class="order-card">

            <h2>Track Your Order</h2>

            <p class="subtitle">
                Check the latest status of your Amazon order.
                Enter your Order ID below to get started.
            </p>

            <form action="order-status"
                  method="get">

                <div class="form-group">

                    <label for="orderId">Order ID</label>

                    <input
                        type="text"
                        id="orderId"
                        name="orderId"
                        placeholder="ORD-123456789"
                        required>

                </div>

                <button type="submit" class="submit-btn">
                    Check Order Status
                </button>

            </form>

            <p class="help-text">
                Please enter your correct Order ID to retrieve
                the latest order information.
            </p>

        </section>

    </main>

    <!-- Footer -->
    <footer class="footer">
        © 2026 Amazon Order Tracking | All rights reserved.
    </footer>

</body>
</html>
```