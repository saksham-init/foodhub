# FoodHub

FoodHub is an online food ordering system developed using JSP, Java and MySQL. It allows customers to browse restaurants, search food items and place orders.

# Project Members
- Project Member 1: [Name]
- Project Member 2: [Name]
- Project Member 3: [Name]
- Project Member 4: [Name]

# Project Supervisor
[Supervisor Name]

## Features
- Customer Registration and Login
- Browse Restaurants and Food Items
- Search Food Items
- Place Orders and View Order History
- Admin Login
- Add Restaurants and Food Items
- View and Update Food Items

## Tech Stack
- **Frontend:** HTML, CSS
- **Backend:** Java, JSP, JDBC
- **Database:** MySQL
- **Server:** Apache Tomcat 10.1
- **IDE:** Visual Studio Code

## Prerequisites
- JDK
- Apache Tomcat 10.1
- MySQL Server and Workbench
- MySQL Connector/J

## Installation & Setup
1. Clone or download this repository.
2. Create a MySQL database named `FoodHub`.
3. Open MySQL Workbench and go to **Server → Data Import**.
4. Select **Import from Self-Contained File** and choose `database/FoodHub.sql`.
5. Select the `FoodHub` schema and click **Start Import**.
6. Configure database username and password in `DBconnection.java`.
7. Add MySQL Connector/J to `WEB-INF/lib`.
8. Run the project using Apache Tomcat.

## Usage
- Open `http://localhost:8080/FoodHub/`.
- Register or log in as a customer to order food.
- Log in as admin to manage restaurants and food items.

## License
Distributed under the MIT License. See `LICENSE` for more information.
