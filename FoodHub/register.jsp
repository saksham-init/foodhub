
<%@ page language="java" import="com.foodhub.DBconnection,java.sql.SQLException,java.sql.Connection,java.sql.PreparedStatement" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Account</title>

    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@500;600;700&family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            background-color: #C7E3E5;
            color: #51434A;
            font-family: 'Poppins', sans-serif;
        }

        hr {
            height: 10px;
        }

        header {
            background-color: whitesmoke;
            padding: 22px 9%;
        }

        nav {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        nav h2 {
            font-family: 'Playfair Display', serif;
            font-size: 60px;
            color: #FCAB10;
        }

        nav a {
            text-decoration: none;
            color: #A7112F;
            margin-left: 30px;
            font-size: 14px;
        }

        nav a:hover {
            color: #A75F75;
        }

        .main {
            min-height: 75vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px 9%;
        }

        .register-box {
            width: 420px;
            max-width: 100%;
            padding: 35px;
            background-color: whitesmoke;
            border-radius: 10px;
        }

        .register-box h1 {
            font-family: 'Trebuchet MS', 'Lucida Sans Unicode', 'Lucida Grande', 'Lucida Sans', Arial, sans-serif;
            color: #FCAB10;
            font-size: 38px;
            text-align: center;
            margin-bottom: 25px;
        }

        .register-box label {
            display: block;
            font-size: 13px;
            margin-bottom: 8px;
        }

        .register-box input[type="text"],
        .register-box input[type="email"],
        .register-box input[type="password"] {
            width: 100%;
            padding: 12px 4px;
            margin-bottom: 20px;
            background: transparent;
            border: none;
            border-bottom: 1px solid #D9C7CB;
            font-family: 'Poppins', sans-serif;
            font-size: 14px;
            outline: none;
        }

        .register-box input:focus {
            border-bottom: 1px solid #C47F91;
        }

        .register-box input[type="submit"] {
            width: 100%;
            background-color: orange;
            color: white;
            border: none;
            border-radius: 30px;
            padding: 14px;
            cursor: pointer;
            font-size: 14px;
            font-family: 'Poppins', sans-serif;
            margin-top: 10px;
        }

        .register-box input[type="submit"]:hover {
            background-color: #C47F91;
        }

        .login-link {
            text-align: center;
            font-size: 13px;
            margin-top: 20px;
            color: #887A80;
        }

        .login-link a {
            color: #C47F91;
            text-decoration: none;
            font-weight: 500;
        }

        .message {
            text-align: center;
            margin-top: 20px;
            font-size: 14px;
        }


        @media (max-width: 768px) {
            nav {
                flex-direction: column;
                gap: 18px;
            }

            nav a {
                margin: 0 10px;
            }

            .main {
                padding: 40px 8%;
            }
        }
    </style>
</head>

<body>

    <!-- HEADER -->
    <header>
        <nav>
            <h2>FoodHub.</h2>

            <div>
                <a href="index.jsp">Home</a>
                <a href="register.jsp">Register</a>
                <a href="admin_login.jsp">Admin</a>
            </div>
        </nav>
    </header>

    <hr>

    <!-- REGISTRATION FORM -->
    <div class="main">

        <div class="register-box">

            <h1><u>Create Account</u></h1>

            <form method="post" action="register.jsp">

                <label for="name">Name</label>
                <input type="text" id="name" name="name" required>

                <label for="email">Email Address</label>
                <input type="email" id="email" name="email" required>

                <label for="pass">Password</label>
                <input type="password" id="pass" name="password" required>

                <input type="submit" value="Create Account" name="b1">

            </form>

            <p class="login-link">
                Already have an account?
                <a href="index.jsp">Login</a>
            </p>

            <div class="message">
                <%
                    if("POST".equals(request.getMethod()))
                    {
                        try(Connection con = DBconnection.getConnection())
                        {
                            String name = request.getParameter("name");
                            String email = request.getParameter("email");
                            String password = request.getParameter("password");

                            PreparedStatement ps = con.prepareStatement(
                                "INSERT INTO customers (name, email, password) VALUES(?,?,?)"
                            );

                            ps.setString(1, name);
                            ps.setString(2, email);
                            ps.setString(3, password);

                            int row = ps.executeUpdate();

                            if(row == 1)
                            {
                                out.println("Account Created Successfully!");
                            }
                        }
                        catch(SQLException e)
                        {
                            out.println("Registration failed");
                        }
                    }
                %>
            </div>

        </div>

    </div>

    <!-- FOOTER -->

 <jsp:include page="footer.jsp" />

</body>
</html>
