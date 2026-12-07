![A sports car from the project vehicle gallery](media/project-cover.gif)

# Car Rental Management System

A desktop car-rental management application built with JavaFX and MySQL. The project provides an admin dashboard for managing a vehicle fleet, customer rentals, returns, and rental-income statistics.

## Features

- Admin authentication
- Add, edit, delete, and search vehicles
- Track vehicle availability
- Register customers and rental periods
- Process vehicle returns
- Dashboard statistics and income charts
- Custom JavaFX UI styled with CSS and FXML

## Tech stack

- Java 8 and JavaFX
- FXML and CSS
- MySQL / MariaDB
- JDBC
- JFreeChart
- NetBeans / Ant project files

## Project structure

```text
Car photos/                         Vehicle images used by the demo data
RentCarSourceCode/clases/           Java, FXML, and CSS source files
RentCarSourceCode/Library+Jpg+ATTRIBUTES/
                                    NetBeans/Ant project metadata
rentcar.sql                         Database schema and sample data
```

## Local setup

1. Install JDK 8, MySQL or MariaDB, and NetBeans with JavaFX support.
2. Create a database named `rentcar` and import `rentcar.sql`.
3. Add the MySQL Connector/J, FontAwesomeFX, and JFreeChart libraries to the project classpath.
4. If needed, update the connection settings in `RentCarSourceCode/clases/database.java`.
5. Place the files from `RentCarSourceCode/clases` in the `carrentalmanagementsystem` package of the NetBeans project, then run `CarRentalManagementSystem.java`.

The included database uses the demo login `adis` / `admin123`. It is sample data only; use environment-based credentials and password hashing in a production application.

## Notes

This is a portfolio project originally created with the Java 8-era JavaFX and NetBeans toolchain. Generated builds, local IDE settings, dependency binaries, and the large local demo recording are intentionally excluded from version control.
