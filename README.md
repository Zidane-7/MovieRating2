# Movie Rating System

A web-based movie rating application built with Java Servlets, JSP, and MySQL.

## Features

- User authentication (login/logout)
- Create new user accounts
- Delete user accounts
- Rate movies (1-5 stars)
- View all movie ratings with averages
- Modern, responsive UI design

## Movies Available

1. The Shawshank Redemption
2. The Godfather
3. The Dark Knight
4. Pulp Fiction
5. Forrest Gump
6. Inception
7. The Matrix
8. Interstellar
9. The Lord of the Rings
10. Fight Club

## Prerequisites

- Java JDK 11 or higher
- Apache Tomcat 10.x or higher (for Jakarta EE support)
- MySQL 8.0 or higher
- Maven 3.6 or higher

## Database Setup

1. Start MySQL server
2. Run the database schema:
   ```bash
   mysql -u root -p < database/schema.sql
   ```

3. Update database credentials in `src/main/java/util/DBConnection.java`:
   ```java
   private static final String USER = "your_username";
   private static final String PASSWORD = "your_password";
   ```

## Build and Deploy

### Using Maven:

1. Build the project:
   ```bash
   mvn clean package
   ```

2. Deploy the generated WAR file:
   - Copy `target/MovieRatingSystem.war` to Tomcat's `webapps` directory
   - Start Tomcat server

3. Access the application:
   ```
   http://localhost:8080/MovieRatingSystem/
   ```

### Using Eclipse:

1. Import as existing project
2. Add project to Tomcat server
3. Run on server

## Default Users

The system comes with 10 pre-configured users:
- Usernames: user1, user2, ..., user10
- Passwords: pass1, pass2, ..., pass10

## Project Structure

```
MovieRatingSystem/
├── src/main/
│   ├── java/
│   │   ├── dao/           # Data Access Objects
│   │   ├── model/         # Entity classes
│   │   ├── servlet/       # Servlet controllers
│   │   └── util/          # Utility classes
│   └── webapp/
│       ├── WEB-INF/
│       │   └── web.xml    # Deployment descriptor
│       ├── index.jsp      # Landing page
│       ├── login.jsp      # Login page
│       ├── createUser.jsp # User registration
│       ├── rateMovie.jsp  # Movie rating page
│       └── viewRatings.jsp # View all ratings
├── database/
│   └── schema.sql         # Database schema
└── pom.xml                # Maven configuration
```

## Technologies Used

- Java 11
- Jakarta Servlet API 6.0
- JSP (JavaServer Pages)
- MySQL 8.0
- JDBC
- HTML5/CSS3
- Maven

## Troubleshooting

### Jakarta Servlet Errors
If you see "jakarta cannot be resolved" errors:
- Ensure you're using Tomcat 10.x or higher
- Run `mvn clean install` to download dependencies
- Check that servlet-api is in your classpath

### Database Connection Issues
- Verify MySQL is running
- Check database credentials in DBConnection.java
- Ensure movie_rating_db database exists

### Port Conflicts
- Default Tomcat port is 8080
- Change in Tomcat's server.xml if needed

## License

This project is for educational purposes.
