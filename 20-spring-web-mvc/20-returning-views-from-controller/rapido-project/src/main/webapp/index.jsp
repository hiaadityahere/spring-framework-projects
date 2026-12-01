<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Rapido - Book Your Ride</title>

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
            padding: 20px 8%;
            color: #ffd600;
            font-size: 28px;
            font-weight: bold;
            letter-spacing: 1px;
        }

        .hero {
            min-height: 85vh;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
            padding: 30px 20px;
        }

        .hero h1 {
            font-size: 52px;
            font-weight: 800;
            margin-bottom: 15px;
        }

        .hero h1 span {
            color: #e5b800;
        }

        .hero p {
            font-size: 18px;
            color: #555;
            margin-bottom: 35px;
        }

        .book-btn {
            display: inline-block;
            background: #ffd600;
            color: #111;
            padding: 16px 38px;
            text-decoration: none;
            font-size: 18px;
            font-weight: bold;
            border-radius: 8px;
            transition: 0.3s;
        }

        .book-btn:hover {
            background: #111;
            color: #ffd600;
            transform: translateY(-3px);
        }

        .footer {
            text-align: center;
            padding: 18px;
            background: #111;
            color: #aaa;
            font-size: 13px;
        }
    </style>
</head>

<body>

    <header class="navbar">
        RAPIDO
    </header>

    <main class="hero">
        <h1>Your Ride,<br><span>Your Way.</span></h1>

        <p>Skip the traffic. Ride smart. Reach faster.</p>

        <a href="showBookingPage" class="book-btn">
            Book Your Ride →
        </a>
    </main>

    <footer class="footer">
        © 2026 Rapido | Your Everyday Ride Partner
    </footer>

</body>
</html>
