<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.time.LocalDateTime" %>
<%@ page import="java.time.format.DateTimeFormatter" %>

<%
    LocalDateTime now = LocalDateTime.now();
    DateTimeFormatter formatter =
        DateTimeFormatter.ofPattern("dd-MM-yyyy hh:mm:ss a");
    String currentTime = now.format(formatter);
%>

<!DOCTYPE html>
<html>
<head>
    <title>Amazon - Online Shopping</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background-color: #e3e6e6;
        }

        /* Header */
        .navbar {
            background-color: #131921;
            color: white;
            padding: 15px 25px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .logo {
            font-size: 26px;
            font-weight: bold;
            color: #ff9900;
        }

        .search-box {
            display: flex;
            width: 45%;
        }

        .search-box input {
            width: 100%;
            padding: 12px;
            border: none;
            outline: none;
        }

        .search-box button {
            background-color: #febd69;
            border: none;
            padding: 12px 20px;
            cursor: pointer;
        }

        .nav-info {
            font-size: 13px;
        }

        /* Secondary Navigation */
        .sub-navbar {
            background-color: #232f3e;
            color: white;
            padding: 12px 25px;
            display: flex;
            gap: 25px;
        }

        /* Main Banner */
        .banner {
            background: linear-gradient(120deg, #232f3e, #52677c);
            color: white;
            padding: 55px 40px;
            text-align: center;
        }

        .banner h1 {
            font-size: 38px;
            margin-bottom: 15px;
        }

        .banner p {
            font-size: 18px;
        }

        /* Products */
        .products {
            padding: 30px;
        }

        .products h2 {
            margin-bottom: 20px;
        }

        .product-container {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
        }

        .product-card {
            background: white;
            padding: 25px;
            text-align: center;
            border-radius: 5px;
        }

        .product-card .emoji {
            font-size: 65px;
            margin: 20px 0;
        }

        .product-card h3 {
            margin-bottom: 10px;
        }

        .product-card p {
            color: #565959;
        }

        /* Footer */
        footer {
            background-color: #131921;
            color: white;
            text-align: center;
            padding: 25px;
            margin-top: 30px;
        }

        .time {
            color: #ff9900;
            margin-top: 12px;
        }

        @media (max-width: 700px) {
            .navbar {
                flex-wrap: wrap;
                gap: 15px;
            }

            .search-box {
                width: 100%;
            }

            .product-container {
                grid-template-columns: repeat(2, 1fr);
            }
        }
    </style>
</head>

<body>

    <!-- Main Navigation -->
    <header class="navbar">

        <div class="logo">amazon</div>

        <div class="nav-info">
            Deliver to India
        </div>

        <div class="search-box">
            <input type="text" placeholder="Search Amazon">
            <button>Search</button>
        </div>

        <div class="nav-info">
            Hello, Sign in<br>
            Account & Lists
        </div>

        <div class="nav-info">
            Returns & Orders
        </div>

        <div class="nav-info">
            🛒 Cart
        </div>

    </header>

    <!-- Secondary Navigation -->
    <nav class="sub-navbar">
        <span>☰ All</span>
        <span>Today's Deals</span>
        <span>Customer Service</span>
        <span>Electronics</span>
        <span>Fashion</span>
        <span>Home & Kitchen</span>
    </nav>

    <!-- Promotional Banner -->
    <section class="banner">
        <h1>Welcome to Amazon</h1>
        <p>Everything you need, delivered to your doorstep.</p>
        <p>Discover amazing deals on your favorite products!</p>
    </section>

    <!-- Product Categories -->
    <section class="products">

        <h2>Explore Our Categories</h2>

        <div class="product-container">

            <div class="product-card">
                <h3>Electronics</h3>
                <div class="emoji">💻</div>
                <p>Laptops, Mobiles & Accessories</p>
            </div>

            <div class="product-card">
                <h3>Fashion</h3>
                <div class="emoji">👕</div>
                <p>Clothing, Shoes & Watches</p>
            </div>

            <div class="product-card">
                <h3>Home & Kitchen</h3>
                <div class="emoji">🏠</div>
                <p>Furniture & Home Appliances</p>
            </div>

            <div class="product-card">
                <h3>Books</h3>
                <div class="emoji">📚</div>
                <p>Books & Educational Materials</p>
            </div>

        </div>

    </section>

    <!-- Footer -->
    <footer>

        <p>© 2026 Amazon-Inspired Shopping Homepage</p>

        <p class="time">
            Current Server Date & Time: <%= currentTime %>
        </p>

    </footer>

</body>
</html>
