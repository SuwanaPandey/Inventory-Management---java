<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Student Form</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #ffc0cb, #fff);
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .container {
            width: 400px;
            background-color: #fff;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 10px 20px rgba(0,0,0,0.15);
        }

        h2 {
            text-align: center;
            color: #e75480;
            margin-bottom: 15px;
        }

        label {
            font-weight: bold;
            display: block;
            margin-bottom: 5px;
            color: #555;
        }

        input, select, textarea {
            width: 100%;
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 14px;
        }

        input:focus, select:focus, textarea:focus {
            border-color: #e75480;
            box-shadow: 0 0 5px rgba(231,84,128,0.5);
            outline: none;
        }

        .gender {
            display: flex;
            gap: 15px;
            margin-bottom: 15px;
        }

        .gender input {
            width: auto;
        }

        button {
            width: 100%;
            padding: 12px;
            background-color: #e75480;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover {
            background-color: #d64570;
        }
    </style>
</head>

<body>
<div class="container">
    <h2>Student Registration Form</h2>

    <form action="user" method="POST" enctype="multipart/form-data">


        <label>Full Name</label>
        <input type="text" name="name" placeholder="Enter your full name">

        <label>Email</label>
        <input type="email" name="email" placeholder="Enter your email">

        <label>Phone</label>
        <input type="text" name="phone" placeholder="98XXXXXXXX">

        <label>Gender</label>
        <div class="gender">
            <label><input type="radio" name="gender" value="Male"> Male</label>
            <label><input type="radio" name="gender" value="Female"> Female</label>
            <label><input type="radio" name="gender" value="Other"> Other</label>
        </div>
<input type = "file" accept ="image/*" name ="image"/>
        <label>Course</label>
        <select name="course">
            <option>Select Course</option>
            <option>BCA</option>
            <option>BBA</option>
            <option>BIT</option>
        </select>

        <label>Address</label>
        <textarea name="address" rows="3" placeholder="Enter your address"></textarea>

        <button type="submit">Submit</button>
    </form>
</div>
</body>
</html>
