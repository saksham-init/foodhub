# FoodHub – Database Setup and Installation Guide

This guide explains how to configure and run the FoodHub JSP project on another computer.

**Important:** The MySQL database and login credentials must be configured separately on every computer. The MySQL Connector/J `.jar` file is already included in the project, so downloading it again is not required.

## 1. Open the Project

1. Download or clone the FoodHub repository from GitHub.
2. Extract the project ZIP file.
3. Open the extracted FoodHub folder in Visual Studio Code.

Make sure the project contains:
- JSP files
- Java source files
- `WEB-INF` folder
- MySQL Connector/J `.jar` file

## 2. Start MySQL and Open MySQL Workbench

1. Start the MySQL Server service.
2. Open MySQL Workbench.
3. Connect to your local MySQL Server using the root account.
4. Enter your MySQL root password.

## 3. Create a MySQL User

It is recommended to create a separate MySQL user for the application instead of using the root account.

Open a new SQL query tab in MySQL Workbench and execute:

```sql
CREATE USER 'foodhub_user'@'localhost'
IDENTIFIED BY 'your_password';
```

Replace `your_password` with a password of your choice.

Now provide the user with permission to access the FoodHub database:

```sql
GRANT ALL PRIVILEGES ON FoodHub.*
TO 'foodhub_user'@'localhost';
```

The database will be created in the next step. MySQL allows this database-level permission to be granted before the database exists.

## 4. Create the FoodHub Database

Execute the following SQL command:

```sql
CREATE DATABASE FoodHub;
```

Select the database:

```sql
USE FoodHub;
```

You can verify its creation using:

```sql
SHOW DATABASES;
```

You should see `FoodHub` in the list.

## 5. Import the FoodHub SQL File

The SQL export contains the database tables and exported data required by the project.

### Using MySQL Workbench

1. Open MySQL Workbench.
2. Connect to your MySQL Server.
3. Select **Server → Data Import**.
4. Choose **Import from Self-Contained File**.
5. Browse and select the `FoodHub.sql` file provided in the repository.
6. Under Default Target Schema, select `FoodHub`.
7. Click **Start Import**.
8. Wait until the import finishes successfully.
9. Refresh the Schemas panel.

### Verify the Imported Database

Execute:

```sql
USE FoodHub;

SHOW TABLES;
```

The required tables should now be visible.

To check whether the data has been imported, execute:

```sql
SELECT * FROM customers;
SELECT * FROM restaurants;
SELECT * FROM food;
SELECT * FROM Orders;
SELECT * FROM order_items;
```

If the SQL export uses different table names or capitalization, use the exact names shown in your imported database.

**Important:** If the SQL file contains its own `CREATE DATABASE` or `USE` statements, check those statements before importing. Make sure the file imports into the intended `FoodHub` database.

## 6. Configure DBconnection.java

Now configure the Java database connection using the username and password created earlier.

### Step 1: Locate the File

Open:

```text
src/com/foodhub/DBconnection.java
```

The exact folder location may differ depending on the project structure.

### Step 2: Update the Credentials

Open `DBconnection.java` and locate the database connection code.

Update the username and password:

```java
package com.foodhub;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBconnection {

    public static Connection getConnection() {

        Connection con = null;

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/FoodHub",
                "foodhub_user",
                "your_password"
            );

        } catch (Exception e) {

            e.printStackTrace();

        }

        return con;
    }
}
```

Replace `your_password` with the actual password you created in Step 3.

**Do not change the database name or JDBC URL unless your MySQL configuration is different.**

Save the file.

## 7. Compile DBconnection.java into DBconnection.class

Java source files (`.java`) must be compiled into Java class files (`.class`) before they can be executed by the Java runtime.

Since FoodHub uses a Java package named `com.foodhub`, the compiled class must be placed in the corresponding package directory.

### Step 1: Open Command Prompt

Open Command Prompt and navigate to the directory containing your project.

### Step 2: Compile the Java File

For a standard Tomcat web application, use:

```bash
javac -cp "WEB-INF/lib/*" -d WEB-INF/classes src/com/foodhub/DBconnection.java
```

This command:

- `javac` – Java compiler.
- `-cp` – Specifies the classpath containing required libraries.
- `-d` – Specifies the output directory.
- `WEB-INF/classes` – Stores compiled Java classes.

**Note:** Adjust the source path if `DBconnection.java` is located somewhere else in your project.

### Step 3: Verify the Compiled File

After successful compilation, verify that the following file exists:

```text
WEB-INF/
    classes/
        com/
            foodhub/
                DBconnection.class
```

If the compilation is successful, there should be no compilation errors.

**Important:** If the project already contains compiled `.class` files, compile the updated Java source into the same location used by the application. Do not place duplicate or outdated versions in different locations.

## 8. Verify the Project Structure

Your project should contain the following important files and directories:

```text
FoodHub/
│
├── index.jsp
├── login.jsp
├── register.jsp
├── home.jsp
│
├── WEB-INF/
│   ├── classes/
│   │   └── com/
│   │       └── foodhub/
│   │           └── DBconnection.class
│   │
│   └── lib/
│       └── mysql-connector-j.jar
│
└── src/
    └── com/
        └── foodhub/
            └── DBconnection.java
```

Other JSP files, Java classes, CSS files and project resources should also remain in their original locations.

## 9. Run FoodHub Using Apache Tomcat

1. Copy the FoodHub application into Tomcat's `webapps` directory if it is not already deployed there.
2. Make sure the compiled Java class is inside `WEB-INF/classes`.
3. Make sure the MySQL Connector/J JAR is inside `WEB-INF/lib`.
4. Start the MySQL Server.
5. Start Apache Tomcat by running `startup.bat` from its `bin` directory.
6. Open your browser.

Visit:

```text
http://localhost:8080/FoodHub/
```

The FoodHub homepage should now appear.

## 10. Common Errors and Solutions

| Error | Possible Solution |
|---|---|
| Access denied for user | Check MySQL username, password and user permissions. |
| Unknown database | Create or import the FoodHub database. |
| No suitable driver found | Verify the JDBC JAR location. |
| ClassNotFoundException | Check whether the compiled class exists in `WEB-INF/classes`. |
| HTTP 404 | Check the Tomcat deployment and application URL. |
| JSP compilation error | Check Java compatibility and Tomcat logs. |
| Table does not exist | Verify that the SQL file was imported into the correct database. |

