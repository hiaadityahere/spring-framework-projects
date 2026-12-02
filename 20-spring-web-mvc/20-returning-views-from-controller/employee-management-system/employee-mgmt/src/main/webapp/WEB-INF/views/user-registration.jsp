
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Zoho | Employee Registration Details</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: Arial, sans-serif;
    }

    body {
        background-color: #f4f6f9;
        color: #333;
    }

    .header {
        background-color: #ffffff;
        padding: 20px 50px;
        border-bottom: 1px solid #e5e7eb;
    }

    .header h1 {
        color: #e42527;
        font-size: 25px;
    }

    .header p {
        color: #666;
        margin-top: 5px;
        font-size: 13px;
    }

    .container {
        display: flex;
        justify-content: center;
        padding: 50px 20px;
    }

    .details-card {
        background-color: #ffffff;
        width: 100%;
        max-width: 550px;
        padding: 35px;
        border-radius: 10px;
        box-shadow: 0 4px 20px rgba(0, 0, 0, 0.06);
    }

    .success {
        text-align: center;
        margin-bottom: 30px;
    }

    .success-icon {
        display: inline-flex;
        justify-content: center;
        align-items: center;
        width: 55px;
        height: 55px;
        border-radius: 50%;
        background-color: #e6f7ed;
        color: #159957;
        font-size: 28px;
        margin-bottom: 15px;
    }

    .success h2 {
        font-size: 22px;
        color: #222;
        margin-bottom: 8px;
    }

    .success p {
        font-size: 14px;
        color: #777;
    }

    .section-title {
        font-size: 16px;
        font-weight: 600;
        margin-bottom: 20px;
        color: #333;
    }

    .detail-row {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 15px 0;
        border-bottom: 1px solid #eeeeee;
        gap: 15px;
    }

    .detail-row:last-child {
        border-bottom: none;
    }

    .detail-label {
        font-size: 14px;
        color: #777;
    }

    .detail-value {
        font-size: 14px;
        font-weight: 600;
        color: #333;
        text-align: right;
        overflow-wrap: anywhere;
    }

    .footer {
        text-align: center;
        color: #888;
        font-size: 12px;
        padding: 20px;
    }
</style>

</head>

<body>

    <header class="header">
        <h1>ZOHO</h1>
        <p>Employee Management System</p>
    </header>

    <div class="container">

        <div class="details-card">

            <div class="success">
                <div class="success-icon">&#10003;</div>
                <h2>Registration Successful!</h2>
                <p>The employee has been successfully registered.</p>
            </div>

            <h3 class="section-title">Employee Registration Details</h3>

            <div class="detail-row">
                <span class="detail-label">Full Name</span>
                <span class="detail-value">${fullName}</span>
            </div>

            <div class="detail-row">
                <span class="detail-label">Department</span>
                <span class="detail-value">${department}</span>
            </div>

            <div class="detail-row">
                <span class="detail-label">Date of Joining</span>
                <span class="detail-value">${doj}</span>
            </div>

            <div class="detail-row">
                <span class="detail-label">Salary</span>
                <span class="detail-value">₹ ${salary}</span>
            </div>

            <div class="detail-row">
                <span class="detail-label">Work Location</span>
                <span class="detail-value">${workLocation}</span>
            </div>

        </div>

    </div>

    <footer class="footer">
        © 2026 Zoho Employee Management System
    </footer>

</body>
</html>
