
<%@ page language="java" %>

<%
    if(session.getAttribute("customer_id") == null)
    {
        response.sendRedirect("index.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FoodHub Home</title>

    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@500;600;700&family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            background-color: #C7E3E5;
            color: #51434A;
            font-family: 'Poppins', sans-serif;
        }

        .main {
            min-height: 75vh;
            padding: 55px 9%;
            text-align: center;
        }

        .main h1 {
            font-family: cursive;
            font-size: 45px;
            color: rgba(30, 60, 180, 0.753);
            margin-bottom: 12px;
        }

        .main p {
            font-size: 15px;
            color: #51434A;
            margin-bottom: 40px;
        }

        .dashboard-cards {
    display: flex;
    justify-content: center;
    flex-wrap: wrap;
    gap: 30px;
}

.card {
    width: 270px;
    background-color: whitesmoke;
    border-radius: 15px;
    overflow: hidden;
    text-decoration: none;
    color: #51434A;
    transition: 0.3s;
    box-shadow: 0 4px 12px rgba(0,0,0,0.10);
}

.card:hover {
    transform: translateY(-8px);
}

.card img {
    width: 100%;
    height: 190px;
    object-fit: cover;
}

.card-content {
    padding: 22px 18px;
}

.card h2 {
    font-family: 'Playfair Display', serif;
    color: #A7112F;
    font-size: 25px;
    margin-bottom: 10px;
}

.card p {
    font-size: 13px;
    margin-bottom: 0;
}
    

        @media (max-width: 768px) {
            .main h1 {
                font-size: 35px;
            }

            .card {
                width: 100%;
                max-width: 350px;
            }
        }
    </style>
    
</head>

<body>

    <jsp:include page="dashboard.jsp" />

    <div class="main">

        <h1>Welcome to FoodHub!</h1>

        <p>Discover delicious food and manage your orders in one place.</p>

       <div class="dashboard-cards">

    <a href="view_restaurant.jsp" class="card">
        <img src="https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=600"
             alt="Restaurant">

        <div class="card-content">
            <h2>Restaurants</h2>
            <p>Explore available restaurants.</p>
        </div>
    </a>

    <a href="search_food.jsp" class="card">
        <img src="https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=600"
             alt="Delicious food">

        <div class="card-content">
            <h2>Search Food</h2>
            <p>Find your favourite food items.</p>
        </div>
    </a>

    <a href="my_orders.jsp" class="card">
        <img src="https://images.unsplash.com/photo-1498837167922-ddd27525d352?w=600"
             alt="Food order">

        <div class="card-content">
            <h2>My Orders</h2>
            <p>View your previous orders.</p>
        </div>
     </a>
     
        
</div>
    </div>

<jsp:include page="footer.jsp" />
</body>
</html>
