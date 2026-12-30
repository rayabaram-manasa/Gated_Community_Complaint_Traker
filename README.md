Markdown# Gated Community Complaint Tracker

A full-stack **Spring MVC + Spring Data JPA + Hibernate + MySQL + JSP** web application for managing maintenance complaints in a gated community across **Blocks A, B, and C**. Residents can raise, edit, cancel, and track their own complaints, while block presidents view and update complaints scoped strictly to their assigned block.

---

## Features

### Resident Portal
* **Self-registration** with block, floor, flat number, and community secret-key verification (public `PRESIDENT` registration is disabled).
* **Raise complaints** under `Plumbing`, `Electrical`, `Security`, or `Cleanliness`.
* **Edit & cancel** your own open/in-progress complaints via a clean Bootstrap modal (updating `floorNumber`, `flatNumber`, and `description`; status cannot be altered by residents).
* **Track live status** updates (`OPEN` → `IN_PROGRESS` → `RESOLVED`) with KPI summary cards.

### President Portal
* **Block-scoped access:** Each president sees only complaints belonging to their own block (`A`, `B`, or `C`).
* **Two-table dashboard:** Separates **Open & Pending Complaints** from **Completed Complaints**.
* **Status updates:** Change complaint statuses (`OPEN`, `IN_PROGRESS`, `RESOLVED`) directly from the dashboard, reflected immediately on the resident's view.

### Seeded Startup Accounts
* `PresidentDataInitializer` listens for `ContextRefreshedEvent` and idempotently seeds Block A, B, and C president accounts on startup (checking `existsByEmail` before inserting).
* Presidents log in through the same `/login` page as residents and are redirected based on their role.

---

## Tech Stack

| Layer | Technology |
| :--- | :--- |
| **Language** | Java 21 (JDK 25.0.3 runtime) |
| **Backend** | Spring MVC, Spring Data JPA, Hibernate ORM 6.6 |
| **Database** | MySQL 8 |
| **Frontend** | JSP, Jakarta JSTL (`jakarta.tags.core`), Bootstrap 5.3.3, Bootstrap Icons |
| **Server** | Apache Tomcat 11.0 |
| **Build Tool** | Maven (WAR packaging) |

---

## Project Architecture

The application uses **Java-based Spring configuration** split into two contexts:

* **`DBConfig`** — Loads `classpath:application.properties`, registers `PropertySourcesPlaceholderConfigurer`, and configures the JDBC `DataSource` (`DriverManagerDataSource`).
* **`JpaConfig`** — Enables `@EnableTransactionManagement` and `@EnableJpaRepositories`, scans `com.gated.entity`, configures Hibernate properties, and registers `JpaTransactionManager`.
* **`RootConfig`** — Parent Spring container scanning `com.gated.builder`, `com.gated.service`, and `com.gated.serviceImpl`, and importing `DBConfig`, `JpaConfig`, and `PresidentDataInitializer`.
* **`WebMvcConfig`** — Child web container with `@EnableWebMvc`, scanning `com.gated.controller` and `com.gated.exception`, and configuring `InternalResourceViewResolver` (`/WEB-INF/views/*.jsp`).
* **`PresidentDataInitializer`** — Seeds default `PRESIDENT` accounts for Blocks A, B, and C on context refresh.

### Package Structure

```text
src/main/
├── java/com/gated/
│   ├── builder/        # ResidentBuilder
│   ├── config/         # DBConfig, JpaConfig, RootConfig, WebMvcConfig, PresidentDataInitializer
│   ├── controller/     # AuthController, ComplaintController
│   ├── dto/            # LoginRequestDTO, RegisterRequestDTO
│   ├── entity/         # Resident, Complaint
│   ├── exception/      # GlobalExceptionHandler
│   ├── repository/     # ResidentRepository, ComplaintRepository
│   ├── service/        # Service interfaces
│   └── serviceImpl/    # AuthServiceImpl and complaint service implementations
├── resources/
│   └── application.properties.example
└── webapp/
    ├── index.jsp
    └── WEB-INF/views/
        ├── login.jsp
        ├── register.jsp
        ├── resident-dashboard.jsp
        └── president-dashboard.jsp

        
Getting StartedPrerequisitesJava 21+MavenMySQL 8Apache Tomcat 11.0Eclipse IDE (Enterprise Java / Dynamic Web Module 6.0)Setup StepsClone the repositoryBashgit clone [https://github.com/rayabaram-manasa/Gated_Community_Complaint_Traker.git](https://github.com/rayabaram-manasa/Gated_Community_Complaint_Traker.git)
cd Gated_Community_Complaint_Traker
Create the MySQL databaseSQLCREATE DATABASE gated_community_db;
Configure application.propertiesCopy src/main/resources/application.properties.example to src/main/resources/application.properties.Fill in your local MySQL username, password, and resident secret key:Propertiesdb.driver=com.mysql.cj.jdbc.Driver
db.url=jdbc:mysql://localhost:3306/gated_community_db?useSSL=false&serverTimezone=UTC
db.username=YOUR_MYSQL_USERNAME
db.password=YOUR_MYSQL_PASSWORD

hibernate.dialect=org.hibernate.dialect.MySQLDialect
hibernate.show_sql=false
hibernate.format_sql=false
hibernate.hbm2ddl.auto=update

app.resident.secret-key=CHANGE_ME_RESIDENT_SECRET
(Note: application.properties is ignored via .gitignore so local secrets are not committed.)Import & Run on Tomcat 11Import as an Existing Maven Project in Eclipse.Ensure the -parameters compiler flag is enabled in project Java Compiler settings if needed for Spring MVC method parameter binding.Run on Apache Tomcat 11.0 (HTTP port 8080).Open: http://localhost:8080/GatedCommunityComplaintTracker/Endpoints OverviewRouteMethodDescription/GETLanding page (index.jsp)/registerGET / POSTResident registration (secret-key validated; PRESIDENT blocked)/loginGET / POSTLogin for residents and presidents (role-based redirect)/logoutGETEnds the active session/complaintsPOSTCreate a new complaint (resident)/complaints/{id}/editPOSTUpdate floor, flat, and description of own complaint (resident)/complaints/{id}/cancelPOSTCancel own complaint (resident)/complaints/{id}/statusPOSTUpdate complaint status (OPEN / IN_PROGRESS / RESOLVED) (president)UI ThemeStyled with a cohesive peacock feather palette (#0B1D3A, #0F4C81, #0E7C7B, #1B998B, #D4AF37, #F2F7F7) using Bootstrap 5.3.3 and Bootstrap Icons across the landing page, auth pages, and both dashboards.NotesThis is a practice project built with classic Spring MVC and JSP to strengthen core architecture and debugging skills (without Spring Boot auto-configuration).Before deploying beyond local demos, add password hashing (e.g., BCrypt), swap DriverManagerDataSource for a pooled DataSource (e.g., HikariCP), and externalize seeded president credentials.
