
<%@ page language="java" %>

<html>
<head>
    <title>FoodHub Admin Dashboard</title>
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
            margin-top: 45px;
        }

        .welcome {
            text-align: center;
            font-size: 22px;
            margin-top: 25px;
        }

        .management-container {
            width: 80%;
            max-width: 350px;
            margin: 35px auto 60px;
            padding: 35px;
            background-color: whitesmoke;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            text-align: center;
        }


        .management-links {
            display: flex;
            flex-direction: column;
            gap: 18px;
            align-items: center;
        }

        .management-links a
         {
            display: inline-block;
            width: 220px;
            padding: 12px;
    
            color: #A7112F;
            text-decoration: none;
            border-radius: 25px;
            font-weight: 600;
            transition: 0.3s;
        }

        .management-links a:hover {
            background-color: #A7112F;
            color: white;
        }

        .logout-container {
            text-align: center;
            margin-bottom: 50px;
        }

        @media (max-width: 600px) {
            .management-container {
                width: 85%;
                padding: 20px;
                box-sizing: border-box;
            }
        }
    </style>
</head>

<body>

    <%
    if(session.getAttribute("admin") == null)
    {
        response.sendRedirect("admin_login.jsp");
        return;
    }
    %>

    <h1>FoodHub Admin Dashboard</h1>

    <h2 class="welcome">Welcome, Admin!</h2>

    <div class="management-container">

        <div class="management-links">
            <a href="add_restaurant.jsp">Add Restaurant</a>
            <a href="add_food.jsp">Add Food Item</a>
            <a href="update_food.jsp">Update Food Item</a>
            <a href="view_food.jsp">View Food</a>
        </div>

    </div>

    <div class="logout-container">
        <a href="logout.jsp" class="logout-link">Logout</a>
    </div>

    <jsp:include page="footer.jsp" />

</body>
</html>
