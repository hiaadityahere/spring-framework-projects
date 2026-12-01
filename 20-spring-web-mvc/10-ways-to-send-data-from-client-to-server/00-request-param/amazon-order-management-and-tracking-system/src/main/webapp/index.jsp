<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Amazon | Order Management</title>

<style>

    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: Arial, Helvetica, sans-serif;
    }

    body {
        background-color: #eaeded;
        color: #111;
        min-height: 100vh;
    }

    /* Header */

    .header {
        background-color: #131921;
        color: white;
        padding: 18px 8%;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .logo {
        font-size: 30px;
        font-weight: bold;
        letter-spacing: -1.5px;
    }

    .logo span {
        color: #ff9900;
    }

    .header-title {
        font-size: 15px;
        color: #ddd;
    }

    /* Main Container */

    .container {
        max-width: 1100px;
        margin: 45px auto;
        padding: 0 20px;
    }

    .page-heading {
        margin-bottom: 30px;
    }

    .page-heading h1 {
        font-size: 28px;
        margin-bottom: 8px;
    }

    .page-heading p {
        color: #565959;
        font-size: 14px;
    }

    /* Cards Grid */

    .card-container {
        display: grid;
        grid-template-columns: repeat(2, 1fr);
        gap: 22px;
    }

    .card {
        background-color: #fff;
        padding: 28px;
        border-radius: 8px;
        box-shadow: 0 2px 7px rgba(0, 0, 0, 0.10);
    }

    .card h2 {
        font-size: 21px;
        margin-bottom: 8px;
        color: #111;
    }

    .card-description {
        color: #565959;
        font-size: 13px;
        margin-bottom: 22px;
        line-height: 1.5;
    }

    /* Form Elements */

    .form-group {
        margin-bottom: 16px;
    }

    .form-group label {
        display: block;
        font-size: 13px;
        font-weight: bold;
        margin-bottom: 8px;
    }

    .form-group input {
        width: 100%;
        padding: 12px;
        border: 1px solid #888c8c;
        border-radius: 4px;
        font-size: 14px;
        outline: none;
    }

    .form-group input:focus {
        border-color: #007185;
        box-shadow: 0 0 4px rgba(0, 113, 133, 0.3);
    }

    /* Buttons */

    .btn {
        display: inline-block;
        width: 100%;
        padding: 12px;
        background-color: #ffd814;
        border: 1px solid #fcd200;
        border-radius: 25px;
        color: #111;
        font-size: 14px;
        font-weight: bold;
        cursor: pointer;
        text-align: center;
        text-decoration: none;
        transition: background-color 0.2s;
    }

    .btn:hover {
        background-color: #f7ca00;
    }

    /* All Orders Link */

    .orders-link {
        display: block;
        text-decoration: none;
        background-color: #fff;
        border: 1px solid #ddd;
        border-radius: 5px;
        padding: 13px;
        text-align: center;
        color: #007185;
        font-weight: bold;
        font-size: 14px;
    }

    .orders-link:hover {
        text-decoration: underline;
        color: #c45500;
    }

    /* Footer */

    .footer {
        background-color: #232f3e;
        color: #ddd;
        text-align: center;
        padding: 22px;
        font-size: 12px;
        margin-top: 50px;
    }

    /* Responsive Design */

    @media (max-width: 700px) {

        .card-container {
            grid-template-columns: 1fr;
        }

        .header {
            padding: 16px 5%;
        }

        .container {
            margin: 30px auto;
        }

        .page-heading h1 {
            font-size: 24px;
        }
    }

</style>

</head>

<body>

    <!-- Header -->

    <header class="header">

        <div class="logo">
            amazon<span>.</span>
        </div>

        <div class="header-title">
            Order Management
        </div>

    </header>


    <!-- Main Content -->

    <main class="container">

        <div class="page-heading">

            <h1>Your Orders</h1>

            <p>
                Manage, track and manage your orders in one place.
            </p>

        </div>


        <div class="card-container">


            <!-- Place Order -->

            <section class="card">

                <h2>Place an Order</h2>

                <p class="card-description">
                    Enter your details to place a new order.
                </p>

                <form action="order/place" method="post">

                    <div class="form-group">

                        <label for="customerName">
                            Customer Name
                        </label>

                        <input
                            type="text"
                            id="customerName"
                            name="customerName"
                            placeholder="Enter your name"
                            required>

                    </div>


                    <div class="form-group">

                        <label for="productName">
                            Product Name
                        </label>

                        <input
                            type="text"
                            id="productName"
                            name="productName"
                            placeholder="e.g. Laptop E1"
                            required>

                    </div>


                    <div class="form-group">

                        <label for="quantity">
                            Quantity
                        </label>

                        <input
                            type="number"
                            id="quantity"
                            name="quantity"
                            placeholder="Enter quantity"
                            min="1"
                            required>

                    </div>


                    <button type="submit" class="btn">
                        Place Order
                    </button>

                </form>

            </section>


            <!-- Track Order -->

            <section class="card">

                <h2>Track Your Order</h2>

                <p class="card-description">
                    Enter your Order ID to check the latest order status.
                </p>

                <form action="order/track" method="get">

                    <div class="form-group">

                        <label for="trackOrderId">
                            Order ID
                        </label>

                        <input
                            type="text"
                            id="trackOrderId"
                            name="orderId"
                            placeholder="ORD-1001"
                            required>

                    </div>

                    <button type="submit" class="btn">
                        Track Order
                    </button>

                </form>

            </section>


            <!-- View All Orders -->

            <section class="card">

                <h2>View All Orders</h2>

                <p class="card-description">
                    View the details and current status of all placed orders.
                </p>

                <a href="orders/all" class="orders-link">
                    View All Orders
                </a>

            </section>


            <!-- Cancel Order -->

            <section class="card">

                <h2>Cancel an Order</h2>

                <p class="card-description">
                    Enter your Order ID to cancel an existing order.
                </p>

                <form action="order/cancel" method="post">

                    <div class="form-group">

                        <label for="cancelOrderId">
                            Order ID
                        </label>

                        <input
                            type="text"
                            id="cancelOrderId"
                            name="orderId"
                            placeholder="ORD-1001"
                            required>

                    </div>

                    <button type="submit" class="btn">
                        Cancel Order
                    </button>

                </form>

            </section>


        </div>

    </main>


    <!-- Footer -->

    <footer class="footer">

        Amazon Order Management | Learning Project

    </footer>

</body>
</html>
```