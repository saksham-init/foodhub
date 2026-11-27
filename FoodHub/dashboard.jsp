
<%@ page language="java" %>

<%
if(session.getAttribute("customer") == null)
{
    response.sendRedirect("index.jsp");
    return;
}
%>

<jsp:useBean id="customer" class="com.foodhub.CustomerBean" scope="session" />

<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@500;600;700&family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

<style>
    .dashboard-header * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    .dashboard-header {
        background-color: whitesmoke;
        padding: 22px 9%;
        font-family: 'Poppins', sans-serif;
    }

    .dashboard-header nav {
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .dashboard-header nav h2 {
        font-family: 'Playfair Display', serif;
        font-size: 60px;
        color: #FCAB10;
    }

    .dashboard-header nav a {
        text-decoration: none;
        color: #A7112F;
        margin-left: 30px;
        font-size: 14px;
    }

    .dashboard-header nav a:hover {
        color: #A75F75;
    }

    .dashboard-header .welcome {
        font-size: 13px;
        color: #51434A;
        margin-top: 3px;
    }

    .dashboard-divider {
        height: 10px;
    }

    @media (max-width: 768px) {
        .dashboard-header nav {
            flex-direction: column;
            gap: 18px;
        }

        .dashboard-header nav a {
            margin: 0 10px;
        }
    }
</style>

<header class="dashboard-header">
    <nav>

        <div>
            <h2>FoodHub.</h2>

            <p class="welcome">
                Welcome,
                <jsp:getProperty name="customer" property="name" />!
            </p>
        </div>

        <div>
            <a href="home.jsp">Home</a>
            <a href="view_restaurant.jsp">Restaurants</a>
            <a href="search_food.jsp">Search Food</a>
            <a href="my_orders.jsp">My Orders</a>
            <a href="logout.jsp">Logout</a>
        </div>

    </nav>
</header>

<hr class="dashboard-divider">
