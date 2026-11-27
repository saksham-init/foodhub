
<%@ page language="java" import="com.foodhub.DBconnection,java.sql.*" %>

<html>
<head>
    <meta charset="UTF-8">
    <title>Search Food</title>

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

        .search-container {
            width: 80%;
            max-width: 900px;
            margin: 30px auto;
            background-color: whitesmoke;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

        .search-form {
            text-align: center;
            margin-bottom: 30px;
        }

        label {
            font-weight: 500;
            margin-right: 10px;
        }

        input[type="text"] {
            padding: 11px;
            width: 250px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-family: 'Poppins', sans-serif;
        }

        input[type="submit"] {
            background-color: #FCAB10;
            color: #51434A;
            border: none;
            padding: 11px 25px;
            border-radius: 25px;
            cursor: pointer;
            font-family: 'Poppins', sans-serif;
            font-weight: 600;
            margin-left: 8px;
        }

        input[type="submit"]:hover {
            background-color: #A7112F;
            color: white;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th {
            background-color: #A7112F;
            color: white;
            padding: 14px;
            text-align: left;
        }

        td {
            padding: 14px;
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

        .order-button {
            text-align: center;
            margin-top: 25px;
        }

        .not-found {
            text-align: center;
            color: #A7112F;
            margin-top: 25px;
        }

        @media (max-width: 600px) {
            .search-container {
                width: 90%;
                padding: 15px;
                box-sizing: border-box;
                overflow-x: auto;
            }

            table {
                min-width: 550px;
            }

            input[type="text"] {
                width: 90%;
                margin: 10px 0;
            }
        }
    </style>
</head>

<body>

    <jsp:include page="dashboard.jsp" />

    <h1>Search Food</h1>

    <div class="search-container">

        <form method="get" action="search_food.jsp" class="search-form">
            <label for="search">Search Food</label>

            <input type="text" name="search" id="search" required>

            <input type="submit" value="Search" name="b1">
        </form>

        <%
        if(request.getParameter("b1") != null)
        {
            String search = request.getParameter("search");

            try(Connection con = DBconnection.getConnection())
            {
                PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM food WHERE name LIKE ?"
                );

                ps.setString(1, "%" + search + "%");

                ResultSet rs = ps.executeQuery();

                boolean found = false;
        %>

        <form method="post" action="place_order.jsp">

            <table>
                <tr>
                    <th>Name</th>
                    <th>Price</th>
                    <th>Restaurant ID</th>
                    <th>Quantity</th>
                </tr>

                <%
                while(rs.next())
                {
                    found = true;

                    int food_id = rs.getInt("food_id");
                    String name = rs.getString("name");
                    double price = rs.getDouble("price");
                    int res_id = rs.getInt("restaurant_id");
                %>

                <tr>
                    <td><%= name %></td>
                    <td>&#8377;<%= price %></td>
                    <td><%= res_id %></td>
                    <td>
                        <input type="number"
                               name="quantity_<%= food_id %>"
                               min="0"
                               value="0">
                    </td>
                </tr>

                <%
                }
                %>

            </table>

            <%
            if(!found)
            {
            %>
                <h3 class="not-found">Food not found!</h3>
            <%
            }
            else
            {
            %>
                <div class="order-button">
                    <input type="submit" value="Place Order">
                </div>
            <%
            }
            %>

        </form>

        <%
            }
            catch(SQLException e)
            {
                out.println("Error: " + e.getMessage());
            }
        }
        %>

    </div>

    <jsp:include page="footer.jsp" />

</body>
</html>
