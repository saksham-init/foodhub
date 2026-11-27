
<%@ page language="java" import="com.foodhub.DBconnection,java.sql.*" %>

<html>
<head>
    <meta charset="UTF-8">
    <title>Update Food</title>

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

        input[type="number"],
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

        h3 {
            text-align: center;
            color: #A7112F;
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

    <h1>Update Food Item</h1>

    <div class="form-container">

        <form method="post" action="update_food.jsp">

            <label>Enter Food ID:</label>

            <input type="number" name="food_id" required>

            <div class="button-container">
                <input type="submit" name="find" value="Find Food">
            </div>

        </form>

        <%
        if(request.getParameter("find") != null)
        {
            int food_id = Integer.parseInt(request.getParameter("food_id"));

            Connection con = DBconnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM food WHERE food_id=?"
            );

            ps.setInt(1, food_id);

            ResultSet rs = ps.executeQuery();

            if(rs.next())
            {
        %>

            <h3>Food Item Found!</h3>

            <form method="post" action="update_food.jsp">

                <input type="hidden" name="food_id"
                       value="<%= rs.getInt("food_id") %>">

                <label>Food Name:</label>

                <input type="text" name="new_name"
                       value="<%= rs.getString("name") %>" required>

                <label>Price:</label>

                <input type="number" name="new_price"
                       value="<%= rs.getDouble("price") %>" required>

                <div class="button-container">
                    <input type="submit" name="update" value="Update Food">
                </div>

            </form>

        <%
            }
            else
            {
                out.println("<h3>Food item not found!</h3>");
            }

            con.close();
        }
        %>

        <%
        if(request.getParameter("update") != null)
        {
            int food_id = Integer.parseInt(request.getParameter("food_id"));

            String new_name = request.getParameter("new_name");

            double new_price = Double.parseDouble(
                request.getParameter("new_price")
            );

            Connection con = DBconnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "UPDATE Food SET name=?, price=? WHERE food_id=?"
            );

            ps.setString(1, new_name);
            ps.setDouble(2, new_price);
            ps.setInt(3, food_id);

            int rows = ps.executeUpdate();

            if(rows > 0)
            {
                out.println("<h3>Food item updated successfully!</h3>");
            }
            else
            {
                out.println("<h3>Food item not updated!</h3>");
            }

            con.close();
        }
        %>

        <a href="admin_home.jsp" class="back-link">Back to Admin Home</a>

    </div>

    <jsp:include page="footer.jsp" />

</body>
</html>
