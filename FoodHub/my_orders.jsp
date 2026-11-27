
<%@ page language="java" import="com.foodhub.DBconnection,java.sql.*" %>

<html>
<head>
    <meta charset="UTF-8">
    <title>My Orders</title>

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

        .orders-container {
            width: 80%;
            max-width: 900px;
            margin: 30px auto 60px;
        }

        .order-card {
            background-color: whitesmoke;
            padding: 25px;
            margin-bottom: 30px;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

        .order-card h2 {
            color: #A7112F;
            font-family: 'Playfair Display', serif;
            margin-top: 0;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        th {
            background-color: #A7112F;
            color: white;
            padding: 12px;
            text-align: left;
        }

        td {
            padding: 12px;
            border-bottom: 1px solid #ddd;
        }

        .order-summary th {
            background-color: #FCAB10;
            color: #51434A;
        }

        .items-heading {
            margin-top: 25px;
            color: #A7112F;
        }

        tr:hover {
            background-color: #F2E5D7;
        }

        .empty-message {
            background-color: whitesmoke;
            padding: 25px;
            text-align: center;
            border-radius: 12px;
            color: #A7112F;
        }

        @media (max-width: 600px) {
            .orders-container {
                width: 90%;
            }

            .order-card {
                padding: 15px;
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
    if(session.getAttribute("customer_id") == null)
    {
        response.sendRedirect("index.jsp");
        return;
    }
    %>

    <jsp:include page="dashboard.jsp" />

    <h1>My Orders</h1>

    <div class="orders-container">

    <%
        int customer_id = (Integer) session.getAttribute("customer_id");

        Connection con = DBconnection.getConnection();

        PreparedStatement ps = con.prepareStatement(
            "SELECT * FROM Orders WHERE customer_id=?"
        );

        ps.setInt(1, customer_id);

        ResultSet rs = ps.executeQuery();

        boolean found = false;

        while(rs.next())
        {
            found = true;

            int order_id = rs.getInt("order_id");
    %>

        <div class="order-card">

            <h2>Order #<%= order_id %></h2>

            <table class="order-summary">
                <tr>
                    <th>Order Date</th>
                    <th>Total Amount</th>
                </tr>

                <tr>
                    <td><%= rs.getString("order_date") %></td>
                    <td>&#8377;<%= rs.getFloat("amount") %></td>
                </tr>
            </table>

            <h3 class="items-heading">Ordered Items</h3>

            <table>
                <tr>
                    <th>Food Name</th>
                    <th>Quantity</th>
                    <th>Item Price</th>
                </tr>

                <%
                    PreparedStatement ps2 = con.prepareStatement(
                        "SELECT Food.name, Order_Items.quantity, Order_Items.item_price " +
                        "FROM Order_Items INNER JOIN Food " +
                        "ON Order_Items.food_id = Food.food_id " +
                        "WHERE Order_Items.order_id=?"
                    );

                    ps2.setInt(1, order_id);

                    ResultSet rs2 = ps2.executeQuery();

                    while(rs2.next())
                    {
                %>

                <tr>
                    <td><%= rs2.getString("name") %></td>
                    <td><%= rs2.getInt("quantity") %></td>
                    <td>&#8377;<%= rs2.getDouble("item_price") %></td>
                </tr>

                <%
                    }

                    rs2.close();
                    ps2.close();
                %>

            </table>

        </div>

    <%
        }

        if(!found)
        {
    %>

        <div class="empty-message">
            <h3>You have not placed any orders yet.</h3>
        </div>

    <%
        }

        rs.close();
        ps.close();
        con.close();
    %>

    </div>

    <jsp:include page="footer.jsp" />

</body>
</html>
