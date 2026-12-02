
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Zoho | Employee Management</title>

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
            align-items: center;
            padding: 50px 20px;
        }

        .registration-card {
            background-color: #ffffff;
            width: 100%;
            max-width: 550px;
            padding: 35px;
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.06);
        }

        .registration-card h2 {
            font-size: 22px;
            margin-bottom: 8px;
            color: #222;
        }

        .registration-card .subtitle {
            color: #777;
            font-size: 14px;
            margin-bottom: 30px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 8px;
            color: #444;
        }

        .form-group input {
            width: 100%;
            padding: 12px;
            border: 1px solid #d5d9df;
            border-radius: 6px;
            font-size: 14px;
            outline: none;
        }

        .form-group input:focus {
            border-color: #e42527;
            box-shadow: 0 0 0 2px rgba(228, 37, 39, 0.1);
        }

        .submit-btn {
            width: 100%;
            padding: 13px;
            background-color: #e42527;
            color: #ffffff;
            border: none;
            border-radius: 6px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            margin-top: 10px;
        }

        .submit-btn:hover {
            background-color: #c91e20;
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
        <div class="registration-card">

            <h2>Employee Registration</h2>
            <p class="subtitle">Enter the employee details to register a new employee.</p>

            <form action="registerUser" method="post">

                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" name="fullName"
                           placeholder="Enter full name" required>
                </div>

                <div class="form-group">
                    <label>Department</label>
                    <input type="text" name="department"
                           placeholder="e.g. Engineering" required>
                </div>

                <div class="form-group">
                    <label>Date of Joining</label>
                    <input type="date" name="doj" required>
                </div>

                <div class="form-group">
                    <label>Salary (INR)</label>
                    <input type="number" name="salary"
                           placeholder="Enter annual salary"
                           min="0" step="0.01" required>
                </div>

                <div class="form-group">
                    <label>Work Location</label>
                    <input type="text" name="workLocation"
                           placeholder="e.g. Bengaluru" required>
                </div>

                <button type="submit" class="submit-btn">
                    Register Employee
                </button>

            </form>
        </div>
    </div>

    <footer class="footer">
        © 2026 Zoho Employee Management System
    </footer>

</body>
</html>
