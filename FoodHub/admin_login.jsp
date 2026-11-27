
<%@ page language="java" import="com.foodhub.DBconnection,java.sql.*" %>

<html>
<head>
    <title>Admin Login</title>
    <meta charset="UTF-8">

    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@500;600;700&family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

    <style>
        body {
            margin: 0;
            background-color: #C7E3E5;
            font-family: 'Poppins', sans-serif;
            color: #51434A;
        }

        h1 {
            text-align: center;
            font-family: cursive;
            font-size: 40px;
            color: rgba(30, 60, 180, 0.753);
            margin-top: 55px;
        }

        .login-container {
            width: 80%;
            max-width: 420px;
            margin: 45px auto 70px;
            padding: 35px;
            background-color: whitesmoke;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
        }

        input[type="text"],
        input[type="password"] {
            width: 100%;
            padding: 12px;
            margin-bottom: 22px;
            border: 1px solid #ccc;
            border-radius: 6px;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        input[type="submit"] {
            display: block;
            margin: 10px auto 0;
            background-color: #FCAB10;
            color: #51434A;
            border: none;
            padding: 12px 35px;
            border-radius: 25px;
            cursor: pointer;
            font-family: 'Poppins', sans-serif;
            font-weight: 600;
        }

        input[type="submit"]:hover {
            background-color: #A7112F;
            color: white;
        }

        .error-message {
            text-align: center;
            color: #A7112F;
            font-weight: 600;
            margin-top: 20px;
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 25px;
            color: #A7112F;
            text-decoration: none;
        }

        .back-link:hover {
            color: #FCAB10;
        }

        @media (max-width: 600px) {
            .login-container {
                width: 85%;
                padding: 20px;
                box-sizing: border-box;
            }
        }
    </style>
</head>

<body>

    <h1>FoodHub Admin Login</h1>

    <div class="login-container">

        <form method="post" action="admin_login.jsp">

            <label>Username:</label>
            <input type="text" name="username" required>

            <label>Password:</label>
            <input type="password" name="password" required>

            <input type="submit" name="login" value="Login">

        </form>

        <%
        if(request.getParameter("login") != null)
        {
            String username = request.getParameter("username");
            String password = request.getParameter("password");

            Connection con = DBconnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM admin WHERE name=? AND password=?"
            );

            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if(rs.next())
            {
                session.setAttribute("admin", username);
                response.sendRedirect("admin_home.jsp");
            }
            else
            {
        %>
                <p class="error-message">Invalid username or password!</p>
        <%
            }

            rs.close();
            ps.close();
            con.close();
        }
        %>

        <a href="index.jsp" class="back-link">Back to Customer Login</a>

    </div>

    <jsp:include page="footer.jsp" />

</body>
</html>
