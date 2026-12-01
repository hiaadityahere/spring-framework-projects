
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Rapido | Booking Confirmation</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: Arial, sans-serif;
        background: #fffbea;
        color: #171717;
    }

    .navbar {
        background: #111;
        color: #ffd600;
        padding: 20px 8%;
        font-size: 26px;
        font-weight: bold;
        letter-spacing: 1px;
    }

    .container {
        min-height: 85vh;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 30px 15px;
    }

    .confirmation-card {
        width: 100%;
        max-width: 500px;
        background: white;
        padding: 35px;
        border-radius: 14px;
        box-shadow: 0 8px 30px rgba(0, 0, 0, 0.08);
        text-align: center;
    }

    .success-icon {
        width: 65px;
        height: 65px;
        background: #fff3b0;
        color: #111;
        border-radius: 50%;
        display: flex;
        justify-content: center;
        align-items: center;
        font-size: 32px;
        margin: 0 auto 20px;
    }

    h2 {
        font-size: 27px;
        margin-bottom: 10px;
    }

    .subtitle {
        color: #777;
        font-size: 14px;
        margin-bottom: 30px;
    }

    .details {
        text-align: left;
        background: #fffbea;
        padding: 20px;
        border-radius: 10px;
    }

    .detail-row {
        display: flex;
        justify-content: space-between;
        gap: 15px;
        padding: 13px 0;
        border-bottom: 1px solid #eee4b9;
        font-size: 14px;
    }

    .detail-row:last-child {
        border-bottom: none;
    }

    .detail-label {
        color: #666;
    }

    .detail-value {
        font-weight: bold;
        text-align: right;
    }

    .otp-box {
        margin-top: 22px;
        padding: 18px;
        background: #111;
        color: #ffd600;
        border-radius: 10px;
    }

    .otp-box p {
        font-size: 13px;
        margin-bottom: 8px;
        color: #ddd;
    }

    .otp {
        font-size: 30px;
        font-weight: bold;
        letter-spacing: 8px;
    }

    .thank-you {
        margin-top: 25px;
        font-size: 14px;
        color: #666;
    }

    .footer {
        background: #111;
        color: #aaa;
        text-align: center;
        padding: 15px;
        font-size: 13px;
    }
</style>
</head>

<body>

    <header class="navbar">
        RAPIDO
    </header>

    <main class="container">

        <div class="confirmation-card">

            <div class="success-icon">&#10003;</div>

            <h2>Ride Confirmed!</h2>
            <p class="subtitle">
                Your booking has been successfully confirmed.
            </p>

            <div class="details">

                <div class="detail-row">
                    <span class="detail-label">Rider Name</span>
                    <span class="detail-value">${riderName}</span>
                </div>

                <div class="detail-row">
                    <span class="detail-label">Vehicle Number</span>
                    <span class="detail-value">${carNo}</span>
                </div>

                <div class="detail-row">
                    <span class="detail-label">Estimated Arrival</span>
                    <span class="detail-value">${eta} min</span>
                </div>

            </div>

            <div class="otp-box">
                <p>Share this OTP with your rider</p>
                <div class="otp">${otp}</div>
            </div>

            <p class="thank-you">
                Thank you for choosing Rapido. Have a safe ride!
            </p>

        </div>

    </main>

    <footer class="footer">
        © 2026 Rapido | Your Everyday Ride Partner
    </footer>

</body>
</html>
