
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Rapido | Book Your Ride</title>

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
	min-height: 90vh;
	display: flex;
	justify-content: center;
	align-items: center;
	padding: 30px 15px;
}

select {
    width: 100%;
    padding: 13px;
    border: 1px solid #ddd;
    border-radius: 7px;
    font-size: 14px;
    outline: none;
    background: white;
    cursor: pointer;
    transition: 0.2s;
}

select:focus {
    border-color: #e5b800;
    box-shadow: 0 0 0 3px rgba(255, 214, 0, 0.15);
}

.booking-card {
	width: 100%;
	max-width: 480px;
	background: white;
	padding: 35px;
	border-radius: 14px;
	box-shadow: 0 8px 30px rgba(0, 0, 0, 0.08);
}

.booking-card h2 {
	font-size: 28px;
	margin-bottom: 8px;
}

.booking-card p {
	color: #777;
	margin-bottom: 28px;
	font-size: 14px;
}

.form-group {
	margin-bottom: 18px;
}

label {
	display: block;
	font-size: 14px;
	font-weight: bold;
	margin-bottom: 8px;
}

input {
	width: 100%;
	padding: 13px;
	border: 1px solid #ddd;
	border-radius: 7px;
	font-size: 14px;
	outline: none;
	transition: 0.2s;
}

input:focus {
	border-color: #e5b800;
	box-shadow: 0 0 0 3px rgba(255, 214, 0, 0.15);
}

.book-btn {
	width: 100%;
	padding: 15px;
	margin-top: 10px;
	background: #ffd600;
	color: #111;
	border: none;
	border-radius: 7px;
	font-size: 16px;
	font-weight: bold;
	cursor: pointer;
	transition: 0.3s;
}

.book-btn:hover {
	background: #111;
	color: #ffd600;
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

	<header class="navbar"> RAPIDO </header>

	<main class="container">

		<div class="booking-card">

			<h2>Book Your Ride</h2>
			<p>Enter your trip details to get started.</p>

			<form action="bookRide" method="post">

				<div class="form-group">
					<label>Mobile Number</label> <input type="tel" name="mobile"
						placeholder="Enter your mobile number" required>
				</div>

				<div class="form-group">
					<label>Pickup Location</label> <input type="text" name="source"
						placeholder="Enter pickup location" required>
				</div>

				<div class="form-group">
					<label>Destination</label> <input type="text" name="destination"
						placeholder="Enter destination" required>
				</div>

				<div class="form-group">
					<label>Ride Type</label> <select name="rideType" required>
						<option value="" disabled selected>Select Ride Type</option>
						<option value="Car">Car</option>
						<option value="Bike">Bike</option>
						<option value="Auto">Auto</option>
					</select>
				</div>

				<div class="form-group">
					<label>Amount (₹)</label> <input type="number" name="amount"
						placeholder="Enter ride amount" min="1" step="0.01" required>
				</div>

				<button type="submit" class="book-btn">BOOK YOUR RIDE →</button>

			</form>

		</div>

	</main>

	<footer class="footer"> © 2026 Rapido | Your Everyday Ride
		Partner </footer>

</body>
</html>
