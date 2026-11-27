<%@ page language="java" import="com.foodhub.DBconnection" %>
<%@ page import="com.foodhub.CustomerBean" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    <% Connection con = DBconnection.getConnection();
       String email=request.getParameter("email");
       String password=request.getParameter("pass");
       PreparedStatement ps = con.prepareStatement("SELECT * FROM customers WHERE email=? and password=?");
       ps.setString(1,email);
       ps.setString(2,password);
       ResultSet rs = ps.executeQuery();
       if(rs.next())
       {
        int customer_id = rs.getInt("customer_id");
        String name = rs.getString("name");
        session.setAttribute("customer_id",customer_id);
        CustomerBean c = new CustomerBean();
        c.setName(name);
        c.setEmail(email);
        c.setCustomer_id(customer_id);
        session.setAttribute("customer" , c);
        response.sendRedirect("home.jsp");
       }
       else{
        %><h2 style="color: red;">Invalid Username/Password !</h2><%
       }
       
    %>
</body>
</html>