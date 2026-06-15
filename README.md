# student-demo

A simple **traditional Spring MVC + JSP** learning project. It shows a form to enter
student details, validates the input on the server, and displays the submitted values.

## Features

- Spring Framework 6.1 (Jakarta namespace), classic XML configuration (`web.xml` + dispatcher context)
- JSP + JSTL views with Spring form tags
- Jakarta Bean Validation (required fields, email format, 10-digit mobile, age 1–120)

### Fields captured

Student ID, First Name, Middle Name (optional), Email Address, Mobile Number, Age.

## Requirements

- JDK 17 or newer
- Maven 3.9+
- (For the Eclipse "Run on Server" flow) Apache Tomcat 10.1+

## Run from the command line

```bash
mvn cargo:run
```

The first run downloads Tomcat 10.1 automatically, then serves the app at:

**http://localhost:8080/student-demo/**

Stop with `Ctrl+C`.

> Note: stop the server before running `mvn clean` — a running Tomcat locks files under
> `target/cargo/`. If a `clean` half-fails, delete `target/cargo` and run `mvn cargo:run` again.

## Run from Eclipse

**Option A — Run on Server (recommended):** Import as an existing Maven project, add an
Apache Tomcat 10.1+ runtime, then right-click the project → **Run As → Run on Server**.

**Option B — Cargo goal:** Import the Maven project, then **Run As → Maven build…** with
goal `cargo:run`.

## Build a WAR for manual deploy

```bash
mvn clean package
```

Drop the resulting `target/student-demo.war` into any Tomcat 10.1+ `webapps/` directory.

## Project structure

```
src/main/
├── java/com/example/studentdemo/
│   ├── model/Student.java          # fields + validation annotations
│   └── controller/StudentController.java
└── webapp/WEB-INF/
    ├── web.xml                     # DispatcherServlet config
    ├── spring-servlet.xml          # component scan + view resolver
    └── views/
        ├── studentForm.jsp         # input form with inline errors
        └── studentDetails.jsp      # displays submitted values
```
