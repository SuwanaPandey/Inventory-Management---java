<%@ page language="java" contentType="text/html charset=UTF-8" isELIgnored="false" %>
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
                height: 100vh;
            }

           /* .container {
                width: 400px;
                background-color: #fff;
                padding: 30px;
                border-radius: 15px;
                box-shadow: 0 10px 20px rgba(0,0,0,0.15);
            }
            */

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
 <h1>Student</h1>

    <div class="container">
        <div class="container">
            <p>Image: </p>
            <img src=${imagePathJ} alt="profile pic"  width="200" height="200"/>
            <p>Name: ${nameJ}</p>
            <p>Gmail:  ${emailJ}</p>
            <p>Address: ${addressJ}</p>
            <p>Gender: ${genderJ} </p>
        </div>
    </div>
</body>
</html>