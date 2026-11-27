
<%@ page language="java" import="com.foodhub.DBconnection,java.sql.*" %>

<%
    if(session.getAttribute("customer_id") == null)
    {
        response.sendRedirect("index.jsp");
        return;
    }

    int customer_id = (Integer) session.getAttribute("customer_id");

    Connection con = DBconnection.getConnection();

    double amount = 0;

    // Retrieve all food items
    PreparedStatement ps = con.prepareStatement(
        "SELECT food_id, price FROM Food"
    );

    ResultSet rs = ps.executeQuery();

    // Calculate total amount
    while(rs.next())
    {
        int food_id = rs.getInt("food_id");
        double price = rs.getDouble("price");

        String quantity_value = request.getParameter("quantity_" + food_id);

        if(quantity_value != null && !quantity_value.equals(""))
        {
            int quantity = Integer.parseInt(quantity_value);

            if(quantity > 0)
            {
                amount = amount + (price * quantity);
            }
        }
    }

    if(amount > 0)
    {
        // Insert order
        PreparedStatement ps2 = con.prepareStatement(
            "INSERT INTO Orders(customer_id, order_date, amount) VALUES(?, NOW(), ?)"
        );

        ps2.setInt(1, customer_id);
        ps2.setDouble(2, amount);

        ps2.executeUpdate();

        // Get order ID
        Statement st = con.createStatement();

        ResultSet rs2 = st.executeQuery("SELECT LAST_INSERT_ID()");

        int order_id = 0;

        if(rs2.next())
        {
            order_id = rs2.getInt(1);
        }

        // Insert selected food items
        PreparedStatement ps3 = con.prepareStatement(
            "INSERT INTO Order_Items(order_id, food_id, quantity, item_price) VALUES(?, ?, ?, ?)"
        );

        PreparedStatement ps4 = con.prepareStatement(
            "SELECT food_id, price FROM Food"
        );

        ResultSet rs3 = ps4.executeQuery();

        while(rs3.next())
        {
            int food_id = rs3.getInt("food_id");
            double price = rs3.getDouble("price");

            String quantity_value = request.getParameter("quantity_" + food_id);

            if(quantity_value != null && !quantity_value.equals(""))
            {
                int quantity = Integer.parseInt(quantity_value);

                if(quantity > 0)
                {
                    ps3.setInt(1, order_id);
                    ps3.setInt(2, food_id);
                    ps3.setInt(3, quantity);
                    ps3.setDouble(4, price);

                    ps3.executeUpdate();
                }
            }
        }

        out.println("<h2>Order placed successfully!</h2>");
        out.println("<p>Order ID: " + order_id + "</p>");
        out.println("<p>Total Amount: &#8377;" + amount + "</p>");
    }
    else
    {
        out.println("<h2>Please select at least one food item.</h2>");
    }

    con.close();
%>
