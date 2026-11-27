
<%@ page language="java" import="com.foodhub.DBconnection,java.sql.Connection,java.sql.PreparedStatement,java.sql.ResultSet,java.sql.SQLException" %>

<!DOCTYPE html>
<html>
<head>
    <title>View Restaurants</title>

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

        .restaurant-container {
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
            background-color: rgba(30, 60, 180, 0.753);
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

        td a {
            color: #A7112F;
            font-weight: 600;
            text-decoration: none;
        }

        td a:hover {
            color: #FCAB10;
            text-decoration: underline;
        }

        @media (max-width: 600px) {
            .restaurant-container {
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

    <h1>Our Restaurants</h1>

    <div class="restaurant-container">

        <table>
            <tr>
                <th>Restaurant ID</th>
                <th>Name</th>
                <th>Address</th>
            </tr>

            <%
            try(Connection con = DBconnection.getConnection())
            {
                PreparedStatement ps = con.prepareStatement("SELECT * FROM restaurants");
                ResultSet rs = ps.executeQuery();

                while(rs.next())
                {
                    String name = rs.getString("name");
                    int res_id = rs.getInt("restaurant_id");
                    String add = rs.getString("address");
            %>

            <tr>
                <td><%= res_id %></td>
                <td>
                    <a href="restaurant_menu.jsp?restaurant_id=<%= res_id %>&restaurant_name=<%= name %>">
                        <%= name %>
                    </a>
                </td>
                <td><%= add %></td>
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

    </div>

    <jsp:include page="footer.jsp" />

</body>
</html>
