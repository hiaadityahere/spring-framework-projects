
<!DOCTYPE html>
<html>
<head>
    <title>IRCTC - Ticket Booking</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f1f5f9;
            min-height: 100vh;
        }

        /* Header */
        .header {
            background: #123b70;
            color: white;
            padding: 20px 8%;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .header h1 {
            font-size: 25px;
            letter-spacing: 1px;
        }

        .header span {
            color: #ffcc33;
        }

        .header p {
            font-size: 13px;
            margin-top: 5px;
            color: #dbeafe;
        }

        /* Navigation */
        .navbar {
            background: #e8edf5;
            padding: 13px 8%;
            border-bottom: 3px solid #e66b35;
        }

        .navbar a {
            color: #123b70;
            text-decoration: none;
            margin-right: 25px;
            font-size: 14px;
            font-weight: bold;
        }

        /* Main Section */
        .container {
            display: flex;
            justify-content: center;
            padding: 55px 20px;
        }

        .booking-card {
            background: white;
            width: 550px;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 25px rgba(0,0,0,0.10);
        }

        .card-header {
            background: #123b70;
            color: white;
            padding: 22px 30px;
        }

        .card-header h2 {
            font-size: 22px;
            margin-bottom: 7px;
        }

        .card-header p {
            font-size: 13px;
            color: #dbeafe;
        }

        /* Form */
        .booking-form {
            padding: 30px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            font-size: 14px;
            font-weight: bold;
            color: #26364a;
            margin-bottom: 8px;
        }

        .form-group input {
            width: 100%;
            padding: 12px;
            border: 1px solid #cbd5e1;
            border-radius: 5px;
            font-size: 14px;
            outline: none;
        }

        .form-group input:focus {
            border-color: #1769aa;
            box-shadow: 0 0 4px rgba(23,105,170,0.25);
        }

        /* Submit Button */
        .submit-btn {
            width: 100%;
            padding: 14px;
            background: #e66b35;
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.2s;
        }

        .submit-btn:hover {
            background: #c95320;
        }

        /* Footer */
        .footer {
            text-align: center;
            padding: 20px;
            color: #64748b;
            font-size: 12px;
        }
    </style>
</head>

<body>

    <header class="header">
        <div>
            <h1>INDIAN <span>RAILWAYS</span></h1>
            <p>Safety | Security | Punctuality</p>
        </div>

        <div>
            <h3>IRCTC</h3>
            <p>Online Ticket Booking</p>
        </div>
    </header>

    <nav class="navbar">
        <a href="#">HOME</a>
        <a href="#">BOOK TICKET</a>
        <a href="#">PNR STATUS</a>
        <a href="#">TRAIN SCHEDULE</a>
    </nav>

    <main class="container">

        <div class="booking-card">

            <div class="card-header">
                <h2>Book Your Train Ticket</h2>
                <p>Enter your journey details to proceed with booking.</p>
            </div>

            <form action="bookTicket" method="post"
                  class="booking-form">

                <div class="form-group">
                    <label>From Station</label>
                    <input type="text" name="from"
                           placeholder="Enter departure station"
                           required>
                </div>

                <div class="form-group">
                    <label>To Station</label>
                    <input type="text" name="to"
                           placeholder="Enter destination station"
                           required>
                </div>

                <div class="form-group">
                    <label>Passenger Name</label>
                    <input type="text" name="paxName"
                           placeholder="Enter passenger name"
                           required>
                </div>

                <div class="form-group">
                    <label>Date of Journey</label>
                    <input type="date" name="doj" required>
                </div>

                <div class="form-group">
                    <label>Train Name</label>
                    <input type="text" name="trainName"
                           placeholder="Enter train name"
                           required>
                </div>

                <input type="submit" value="BOOK TICKET"
                       class="submit-btn">

            </form>

        </div>

    </main>

    <footer class="footer">
        © 2026 Indian Railways - Online Ticket Booking
    </footer>

</body>
</html>
