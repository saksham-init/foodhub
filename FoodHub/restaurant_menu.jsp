
<%@ page language="java" import="com.foodhub.DBconnection,java.sql.*" %>

<html>
<head>
    <title>Restaurant Menu</title>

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

        .menu-container {
            width: 80%;
            max-width: 900px;
            margin: 30px auto 60px;
            background-color: whitesmoke;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            background-color: #A7112F;
            color: white;
            padding: 15px;
            text-align: left;
        }

        td {
            padding: 15px;
            border-bottom: 1px solid #ddd;
        }

        tr:hover {
            background-color: #F2E5D7;
        }

        input[type="number"] {
            width: 65px;
            padding: 7px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        input[type="submit"] {
            background-color: #FCAB10;
            color: #51434A;
            border: none;
            padding: 12px 28px;
            border-radius: 25px;
            cursor: pointer;
            font-family: 'Poppins', sans-serif;
            font-weight: 600;
        }

        input[type="submit"]:hover {
            background-color: #A7112F;
            color: white;
        }

        .order-button {
            text-align: center;
            margin-top: 25px;
        }

        @media (max-width: 600px) {
            .menu-container {
                width: 90%;
                padding: 15px;
                box-sizing: border-box;
                overflow-x: auto;
            }

            table {
                min-width: 450px;
            }
        }
    </style>
</head>

<body>

    <jsp:include page="dashboard.jsp" />

    <%
        if(session.getAttribute("customer_id") == null)
        {
            response.sendRedirect("index.jsp");
            return;
        }
    %>

    <h1><%= request.getParameter("restaurant_name") %></h1>

    <div class="menu-container">

        <form method="post" action="place_order.jsp">

            <table>
                <tr>
                    <th>Food ID</th>
                    <th>Food Name</th>
                    <th>Price</th>
                    <th>Quantity</th>
                </tr>

                <%
                try(Connection con = DBconnection.getConnection())
                {
                    int res_id = Integer.parseInt(request.getParameter("restaurant_id"));

                    PreparedStatement ps = con.prepareStatement(
                        "SELECT food_id, name, price FROM food WHERE restaurant_id=?"
                    );

                    ps.setInt(1, res_id);

                    ResultSet rs = ps.executeQuery();

                    while(rs.next())
                    {
                        int food_id = rs.getInt("food_id");
                        String name = rs.getString("name");
                        java.math.BigDecimal price = rs.getBigDecimal("price");
                %>

                <tr>
                    <td><%= food_id %></td>
                    <td><%= name %></td>
                    <td>&#8377;<%= price %></td>
                    <td>
                        <input type="number"
                               name="quantity_<%= food_id %>"
                               min="0"
                               value="0">
                    </td>
                </tr>

                <%
                    }
                }
                catch(Exception e)
                {
                    out.println("Error loading menu.");
                }
                %>

            </table>

            <input type="hidden" name="restaurant_id"
                   value="<%= request.getParameter("restaurant_id") %>">

            <div class="order-button">
                <input type="submit" value="Place Order">
            </div>

        </form>

    </div>

    <jsp:include page="footer.jsp" />

</body>
</html>
