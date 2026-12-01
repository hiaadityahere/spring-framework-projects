
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Zepto | Order Details</title>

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
        padding: 20px;
    }

    .container {
        width: 480px;
        background: #fff;
        padding: 35px;
        border-radius: 16px;
        box-shadow: 0 8px 30px rgba(50, 20, 100, 0.10);
    }

    .brand {
        text-align: center;
        color: #5c1fc1;
        font-size: 32px;
        font-weight: bold;
        margin-bottom: 8px;
    }

    .subtitle {
        text-align: center;
        color: #888;
        font-size: 13px;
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

    .details {
        background: #faf9fd;
        border: 1px solid #eeeaf5;
        border-radius: 10px;
        padding: 20px;
    }

    .detail-row {
        display: flex;
        justify-content: space-between;
        align-items: flex-start;
        gap: 15px;
        padding: 14px 0;
        border-bottom: 1px solid #eee;
    }

    .detail-row:last-child {
        border-bottom: none;
    }

    .label {
        color: #777;
        font-size: 14px;
    }

    .value {
        color: #292333;
        font-size: 14px;
        font-weight: 600;
        text-align: right;
        overflow-wrap: anywhere;
    }

    .status {
        background: #fff4cc;
        color: #936500;
        padding: 6px 12px;
        border-radius: 20px;
        font-size: 12px;
        font-weight: bold;
    }

    .remarks {
        margin-top: 20px;
        padding: 15px;
        background: #f4efff;
        border-left: 4px solid #5c1fc1;
        border-radius: 6px;
    }

    .remarks h3 {
        color: #5c1fc1;
        font-size: 14px;
        margin-bottom: 8px;
    }

    .remarks p {
        color: #555;
        font-size: 13px;
        line-height: 1.5;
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

    <h2>Order Details</h2>
    <p class="description">Here is the latest information about your order.</p>

    <div class="details">

        <div class="detail-row">
            <span class="label">Order ID</span>
            <span class="value">${orderId}</span>
        </div>

        <div class="detail-row">
            <span class="label">Product Name</span>
            <span class="value">${productName}</span>
        </div>

        <div class="detail-row">
            <span class="label">Order Time</span>
            <span class="value">${orderTime}</span>
        </div>

        <div class="detail-row">
            <span class="label">Order Status</span>
            <span class="status">${orderStatus}</span>
        </div>

    </div>

    <div class="remarks">
        <h3>Order Remarks</h3>
        <p>${remarks}</p>
    </div>

    <div class="footer">
        © 2026 Zepto. All rights reserved.
    </div>

</div>

</body>
</html>
