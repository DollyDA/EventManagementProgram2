<!DOCTYPE html>
<html>
<head>
    <title>Add Event</title>
    <style>
        body {
            background-color: #ffe6f0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            text-align: center;
            padding-top: 50px;
        }
        h2 {
            color: #d63384;
            font-size: 28px;
        }
        form {
            background-color: #fff0f5;
            display: inline-block;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.2);
        }
        input[type="text"], input[type="date"] {
            padding: 10px;
            border: 1px solid #ffb6c1;
            border-radius: 8px;
            width: 200px;
            margin-bottom: 15px;
            display: block;
            margin-left: auto;
            margin-right: auto;
        }
        input[type="submit"] {
            background-color: #ff69b4;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
        }
        input[type="submit"]:hover {
            background-color: #ff1493;
        }
    </style>
</head>
<body>
    <h2>🎉 Add Event 🗓️</h2>
    <form action="/add-event" method="post">
        <label>📛 Name:</label> 
        <input type="text" name="name" required/><br/>

        <label>📅 Date:</label> 
        <input type="date" name="date" required/><br/>

        <label>📍 Location:</label> 
        <input type="text" name="location" required/><br/>

        <input type="submit" value="➕ Add Event"/>
    </form>
</body>
</html>
