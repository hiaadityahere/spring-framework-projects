
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Zepto | Order Status</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            background: #f7f5ff;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .container {
            width: 420px;
            background: #ffffff;
            padding: 35px;
            border-radius: 16px;
            box-shadow: 0 8px 30px rgba(50, 20, 100, 0.10);
        }

        .brand {
            color: #5c1fc1;
            font-size: 32px;
            font-weight: bold;
            text-align: center;
            margin-bottom: 8px;
        }

        .subtitle {
            text-align: center;
            color: #777;
            font-size: 14px;
            margin-bottom: 30px;
        }

        h2 {
            color: #24202c;
            font-size: 22px;
            margin-bottom: 8px;
        }

        .description {
            color: #888;
            font-size: 13px;
            margin-bottom: 25px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            font-size: 14px;
            font-weight: 600;
            color: #333;
            margin-bottom: 8px;
        }

        input[type="text"] {
            width: 100%;
            padding: 13px;
            border: 1px solid #ddd;
            border-radius: 8px;
            outline: none;
            font-size: 14px;
            transition: 0.2s;
        }

        input[type="text"]:focus {
            border-color: #5c1fc1;
            box-shadow: 0 0 0 3px rgba(92, 31, 193, 0.1);
        }

        input[type="submit"] {
            width: 100%;
            padding: 14px;
            margin-top: 8px;
            background: #ffd500;
            color: #24202c;
            border: none;
            border-radius: 8px;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.2s;
        }

        input[type="submit"]:hover {
            background: #f2c900;
            transform: translateY(-1px);
        }

        .footer {
            text-align: center;
            color: #999;
            font-size: 12px;
            margin-top: 25px;
        }
    </style>
</head>

<body>

    <div class="container">

        <div class="brand">zepto</div>
        <p class="subtitle">Delivering happiness at your doorstep</p>

        <h2>Track Your Order</h2>
        <p class="description">
            Enter your order details to check the current status.
        </p>

        <form action="orderStatus" method="get">

            <div class="form-group">
                <label for="orderId">Order ID</label>
                <input
                    type="text"
                    id="orderId"
                    name="orderId"
                    placeholder="Enter your Order ID"
                    required>
            </div>

            <div class="form-group">
                <label for="productName">Product Name</label>
                <input
                    type="text"
                    id="productName"
                    name="productName"
                    placeholder="Enter the Product Name"
                    required>
            </div>

            <input type="submit" value="Check Order Status">

        </form>

        <div class="footer">
            © 2026 Zepto. All rights reserved.
        </div>

    </div>

</body>
</html>
