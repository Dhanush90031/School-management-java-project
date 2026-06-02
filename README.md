# Smart School Management System

## Project Overview
A comprehensive school management system with Admin and Teacher portals.
Built using Java (Servlet/JSP), MySQL, and Bootstrap 5.

## Project Structure
- **Backend**: Java Servlets, DAO Pattern, JDBC
- **Frontend**: JSP, JSTL, HTML5, CSS3, Bootstrap 5
- **Database**: MySQL

## Prerequisites
1.  **JDK 8+**
2.  **Apache Maven**
3.  **Apache Tomcat 9+**
4.  **MySQL Server**

## Setup Instructions

### 1. Database Setup
1.  Open MySQL Workbench or CLI.
2.  Run the script `database.sql` located in the root directory.
    - This creates the database `smart_school_db`.
    - Creates user tables and inserts default credentials.
    - **Default Admin**: `admin` / `admin123`
    - **Default Teacher**: `teacher1` / `teacher123`

### 2. Configure Database Connection
1.  Open `src/main/java/com/smartschool/util/DBConnection.java`.
2.  Update the `USER` and `PASSWORD` constants to match your local MySQL installation.

### 3. Build & Run
1.  Open a terminal in the project root.
2.  Run: `mvn clean install`
3.  Deploy the generated `.war` file to your Tomcat `webapps` folder.
    - OR run via IDE (Eclipse/IntelliJ) configured with Tomcat.
4.  Access the application at: `http://localhost:8080/smart-school/`

## Features Implemented
- **Login/Logout**: Role-based authentication.
- **Admin Dashboard**:
    - Manage Students (Add/List)
    - 10 Quick Action Links
- **Teacher Dashboard**:
    - View Assigned Classes
    - 10 Quick Action Links

## Next Steps
- Implement the logic for the remaining 18 use cases following the pattern established in `StudentServlet` and `MyClassesServlet`.
