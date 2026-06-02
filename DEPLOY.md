# How to Run Smart School System

## Prerequisites
1.  **Java JDK 8 or higher** installed.
2.  **Maven** installed and configured in system PATH.
3.  **MySQL Server** installed and running.
4.  **Apache Tomcat 9** (Optional, if using manual deployment).

## Step 1: Database Setup
1.  Open your MySQL Workbench or Command Line.
2.  Create the database and tables by importing the `database.sql` file included in this project.
    *   **Command Line:** `mysql -u root -p < database.sql`
3.  **Important:** Check `src/main/java/com/smartschool/util/DBConnection.java`.
    *   Ensure the `URL`, `USER`, and `PASSWORD` match your local MySQL configuration.
    *   Default is: `jdbc:mysql://localhost:3306/smart_school_db`, User: `root`, Password: `password`.

## Step 2: Build the Application
Open your terminal/command prompt in the project folder and run:
```bash
mvn clean install
```
This will create a `smart-school.war` file in the `target` folder.

## Step 3: Run the Server

### Option A: Quick Run (using Maven)
I have added a plugin so you can run it directly without installing a separate server.
Run this command:
```bash
mvn tomcat7:run
```
*   Access the app at: [http://localhost:8080/smart-school](http://localhost:8080/smart-school)

### Option B: Manual Deployment (Tomcat)
1.  Download and install **Apache Tomcat**.
2.  Copy the `smart-school.war` file from the `target` folder.
3.  Paste it into the `webapps` folder inside your Tomcat installation directory.
4.  Start Tomcat (run `bin/startup.bat`).
5.  Access the app at: [http://localhost:8080/smart-school](http://localhost:8080/smart-school)

## Login Credentials (Default)
*   **Admin:** `admin` / `admin123`
*   **Teacher:** `teacher1` / `teacher123`
