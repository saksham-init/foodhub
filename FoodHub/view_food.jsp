
<%@ page language="java" import="com.foodhub.DBconnection,java.sql.Connection,java.sql.PreparedStatement,java.sql.ResultSet,java.sql.SQLException" %>

<html>
<head>
    <meta charset="UTF-8">
    <title>View Food</title>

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

        .food-container {
            width: 80%;
            max-width: 900px;
            margin: 35px auto 60px;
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
            .food-container {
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

    <%
    if(session.getAttribute("admin") == null)
    {
        response.sendRedirect("admin_login.jsp");
        return;
    }
    %>

    <h1>Food Items</h1>

    <div class="food-container">

        <table>
            <tr>
                <th>Restaurant ID</th>
                <th>Food Name</th>
                <th>Price</th>
            </tr>

            <%
            try(Connection con = DBconnection.getConnection())
            {
                PreparedStatement ps = con.prepareStatement("SELECT * FROM food");

                ResultSet rs = ps.executeQuery();

                while(rs.next())
                {
                    String name = rs.getString("name");
                    int res_id = rs.getInt("restaurant_id");
                    float price = rs.getFloat("price");
            %>

            <tr>
                <td><%= res_id %></td>
                <td><%= name %></td>
                <td>&#8377;<%= price %></td>
            </tr>

            <%
                }
            }
            catch(SQLException e)
            {
                out.println("Error");
            }
            %>

        </table>

        <a href="admin_home.jsp" class="back-link">Back to Admin Home</a>

    </div>

    <jsp:include page="footer.jsp" />

</body>
</html>
