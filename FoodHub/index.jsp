
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FoodHub</title>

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
        hr{
            height: 10px;
        }

        /* HEADER */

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

        /* MAIN SECTION */

        .main {
            min-height: 82vh;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 60px;
            padding: 55px 9%;
        }

        .content {
            width: 50%;
        }


        .content h1 {
            font-family: 'Playfair Display', serif;
            font-size: 55px;
            line-height: 1.2;
            font-weight: 600;
            margin-bottom: 22px;
        }

        .content h1 span {
            color: #C47F91;
        }


        /* LOGIN FORM */

        .login-section {
            max-width: 390px;
        }

        .login-section h2 {
            font-family: 'Brush Script MT';
            color: #A7112F;
            font-size: 40px;
            font-weight: 400;
            margin-bottom: 25px;
        }

        .login-section label {
            display: block;
            font-size: 13px;
            margin-bottom: 8px;
        }

        .login-section input {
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

        .login-section input:focus {
            border-bottom: 1px solid #C47F91;
        }

        .login-section input[type="submit"] {
            background-color: orange;
            color: white;
            border: none;
            border-radius: 30px;
            padding: 14px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            margin-top: 5px;
        }

        .login-section input[type="submit"]:hover {
            background-color: #C47F91;
        }

        .register-link {
            font-size: 13px;
            margin-top: 12px;
            color: #887A80;
        }

        .register-link a {
            color: #C47F91;
            text-decoration: none;
            font-weight: 500;
        }

        /* FOOD IMAGE */

        .food-image {
            width: 46%;
        }

        .food-image img {
            width: 100%;
            height: 450px;
            object-fit: cover;
            border-radius: 48% 48% 8% 8%;
        }

        /* FOOTER */

        footer {
            background-color: #F2E5D7;
            text-align: center;
            padding: 25px 9%;
            color: black;
        }

        footer p {
            font-style: italic;
            font-weight: 500;
            font-family: monospace;
            font-size: 17px;
        }

        /* MOBILE VIEW */

        @media (max-width: 768px) {

            nav {
                flex-direction: column;
                gap: 18px;
            }

            nav a {
                margin: 0 10px;
            }

            .main {
                flex-direction: column;
                padding: 40px 8%;
            }

            .content, .food-image {
                width: 100%;
            }

            .content h1 {
                font-size: 40px;
            }

            .food-image img {
                height: 320px;
            }

            .login-section {
                width: 100%;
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
    </header> <hr>


    <!-- MAIN SECTION -->

    <div class="main">

        <div class="content">


            <div class="login-section">

                <h2>Welcome Back !!</h2>

                <form method="post" action="login.jsp">

                    <label>Email Address</label>
                    <input type="text" name="email" required>

                    <label>Password</label>
                    <input type="password" name="pass" required>

                    <input type="submit" value="Login" name="b1">

                </form>

                <p class="register-link">
                    New to FoodHub?
                    <a href="register.jsp">Create an account</a>
                </p>

            </div>

        </div>


        <div class="food-image">
            <img src="https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=900"
                 alt="Delicious food">
        </div>

    </div>


    <!-- FOOTER -->
    <hr>
    <footer>
        <p>Project on JSP</p>
    </footer>

</body>
</html>
