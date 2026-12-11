🏦 Apex Trust Bank – Bank Management System

📌 Project Overview

Apex Trust Bank is a desktop-based Bank Management System developed using Java. The application provides a centralized platform for managing banking operations, customer accounts, financial transactions, and banking reports through an interactive graphical user interface.

The project follows a modular architecture using JavaFX, JDBC, MySQL, and the MVC design pattern.

🚀 Key Features

- User Authentication: Secure login system with role-based access.
- Account Management: Create, manage, and view customer accounts.
- Deposit Operations: Deposit money into customer accounts.
- Withdrawal Operations: Process withdrawals with balance validation.
- Fund Transfers: Transfer funds between accounts.
- Transaction History: Track and view financial transactions.
- Dashboard: Display banking statistics and graphical reports.
- Financial Reports: Generate account statements and transaction reports.
- CSV Export: Export transaction records and financial reports.
- Security Monitoring: Maintain security audit records and monitor banking operations.
- Notifications: Display transaction updates and operational alerts.

🛠️ Technologies Used

- Java 21
- JavaFX
- FXML
- CSS
- Apache Maven
- MySQL
- JDBC
- SQL

🏗️ Architecture

The application follows the Model-View-Controller (MVC) architecture along with:

- Model Layer – Handles banking data and entities.
- View Layer – JavaFX and FXML-based user interface.
- Controller Layer – Manages user interactions.
- Service Layer – Implements banking business logic.
- DAO Layer – Handles database operations.

📂 Project Structure

Apex-Trust-Bank/
│
├── database/
│   └── schema.sql
│
├── docs/
│   ├── TEAM_TASKS.md
│   └── INTEGRATION_GUIDE.md
│
├── src/
│   └── main/
│       ├── java/
│       │   └── com/bank/
│       │       ├── controller/
│       │       ├── dao/
│       │       ├── model/
│       │       ├── service/
│       │       └── Main.java
│       │
│       └── resources/
│
├── pom.xml
├── .gitignore
├── .env.example
└── README.md

⚙️ Installation and Setup

Prerequisites

- Java JDK 21
- Apache Maven 3.8+
- MySQL Server 8.0+

Steps to Run

1. Clone the repository:

git clone YOUR_GITHUB_REPOSITORY_URL

2. Navigate to the project directory:

cd sourcecode

3. Configure the database using the SQL file provided in the "database" folder.

4. Configure the environment variables using ".env.example".

5. Build the project:

mvn clean compile

6. Run the application:

mvn javafx:run

🎯 Project Objective

The main objective of this project is to develop a user-friendly and modular banking application that simplifies banking operations, improves transaction management, and demonstrates practical implementation of Java programming, database connectivity, and software engineering concepts.

📌 Project Status

Academic Group Project – Developed for educational and practical learning purposes.
