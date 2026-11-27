
<%@ page language="java" import="com.foodhub.DBconnection,java.sql.SQLException,java.sql.Connection,java.sql.PreparedStatement" %>

<html>
<head>
    <meta charset="UTF-8">
    <title>Add Food</title>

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
            font-size: 38px;
            color: rgba(30, 60, 180, 0.753);
            margin-top: 45px;
        }

        .form-container {
            width: 80%;
            max-width: 500px;
            margin: 35px auto 60px;
            background-color: whitesmoke;
            padding: 35px;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
        }

        input[type="text"] {
            width: 100%;
            padding: 12px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 6px;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        input[type="submit"] {
            background-color: #FCAB10;
            color: #51434A;
            border: none;
            padding: 12px 25px;
            border-radius: 25px;
            cursor: pointer;
            font-family: 'Poppins', sans-serif;
            font-weight: 600;
        }

        input[type="submit"]:hover {
            background-color: #A7112F;
            color: white;
        }

        .button-container {
            text-align: center;
        }

        .message {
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
            font-weight: 500;
        }

        .back-link:hover {
            color: #FCAB10;
        }

        @media (max-width: 600px) {
            .form-container {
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

    <h1>Add Food</h1>

    <div class="form-container">

        <form method="post" action="add_food.jsp">

            <label for="name">Food Name</label>
            <input type="text" id="name" name="name" required>

            <label for="price">Price</label>
            <input type="text" id="price" name="price" required>

            <label for="id">Restaurant ID</label>
            <input type="text" id="id" name="res_id" required>

            <div class="button-container">
                <input type="submit" value="Add Food" name="b1">
            </div>

        </form>

        <%
        if("POST".equals(request.getMethod()))
        {
            try(Connection con = DBconnection.getConnection())
            {
                String name = request.getParameter("name");
                String p = request.getParameter("price");
                String id = request.getParameter("res_id");

                int res_id = Integer.parseInt(id);
                int price = Integer.parseInt(p);

                PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO food (name, price, restaurant_id) VALUES(?,?,?)"
                );

                ps.setString(1, name);
                ps.setInt(2, price);
                ps.setInt(3, res_id);

                int row = ps.executeUpdate();

                if(row == 1)
                {
        %>
                    <p class="message">Food Added Successfully!</p>
        <%
                }
            }
            catch(SQLException e)
            {
        %>
                <p class="message">Food could not be added.</p>
        <%
            }
        }
        %>

        <a href="admin_home.jsp" class="back-link">Back to Admin Home</a>

    </div>

    <jsp:include page="footer.jsp" />

</body>
</html>
