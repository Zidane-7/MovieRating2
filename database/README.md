# Database Setup Instructions

## Prerequisites
- MySQL Server installed and running
- MySQL JDBC Driver (mysql-connector-java.jar) added to your project

## Setup Steps

1. **Start MySQL Server**
   - Make sure MySQL is running on localhost:3306

2. **Run the SQL Script**
   - Open MySQL Workbench or command line
   - Execute the schema.sql file:
   ```
   mysql -u root -p < schema.sql
   ```
   Or copy and paste the contents into MySQL Workbench

3. **Update Database Credentials**
   - Open `src/main/java/util/DBConnection.java`
   - Update these values if needed:
     - URL: jdbc:mysql://localhost:3306/movie_rating_db
     - USER: root
     - PASSWORD: root

4. **Add MySQL JDBC Driver**
   - Download mysql-connector-java-8.x.x.jar
   - Add to your project's build path:
     - Right-click project → Build Path → Configure Build Path
     - Libraries tab → Add External JARs
     - Select the mysql-connector-java jar file
   - Or add to WEB-INF/lib folder

5. **Deploy to Tomcat**
   - Clean and build the project
   - Deploy to Tomcat server
   - Access at: http://localhost:8080/MovieR/

## Database Structure

- **users** table: Stores 10 users (user1-user10 with pass1-pass10)
- **movies** table: Stores 10 movies (movie1-movie10)
- **ratings** table: Stores user ratings for movies

## Testing
- Login with any user (user1/pass1 through user10/pass10)
- Rate movies
- View average ratings
