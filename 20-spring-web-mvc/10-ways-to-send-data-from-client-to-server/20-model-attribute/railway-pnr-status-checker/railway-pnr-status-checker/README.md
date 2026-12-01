# IRCTC Ticket Booking (Spring Web MVC `@ModelAttribute`)

This Spring Web MVC web application demonstrates binding multiple HTML form fields into a single Java model object (`Booking`) using **`@ModelAttribute`** on a **`@PostMapping`** handler.

## Tech Stack

* Java 17
* Maven
* Spring Web MVC 6.1.21
* Apache Tomcat 10.1
* JSP / HTML / CSS
* Eclipse IDE

## Prerequisites

* Java 17
* Maven
* Apache Tomcat 10.1 (required for Spring 6 / Jakarta EE `jakarta.servlet`)
* Eclipse IDE (for Enterprise Java and Web Developers)
* Git

## Concept

* **`@ModelAttribute` Form Binding**: Instead of declaring many `@RequestParam` arguments, Spring instantiates `Booking` using its no-arg constructor and calls setters (`setFrom`, `setTo`, `setPaxName`, `setDoj`, `setTrainName`) matching the HTML `<input name="...">` attributes.
* **`@PostMapping` & `@ResponseBody`**: Handles the `POST /bookTicket` form submission and returns `"Ticket Booked "` directly to the HTTP response body.

---

## Step 1: Create the Maven Project

Standard Maven Webapp Setup with these values:

| Field | Value |
|---|---|
| Archetype | `maven-archetype-webapp` |
| Group Id | `booking` |
| Artifact Id | `railway-pnr-status-checker` |
| Version | `0.0.1-SNAPSHOT` |
| Packaging | `war` |

## Step 2: Add Dependencies

Add the dependency inside `<dependencies>` in `pom.xml`.

```xml
<dependency>
    <groupId>org.springframework</groupId>
    <artifactId>spring-webmvc</artifactId>
    <version>6.1.21</version>
</dependency>
```

## Step 3: Create the Classes

| Class | Package | Purpose |
|---|---|---|
| `Booking` | `com.irctc.model` | Model POJO holding `from`, `to`, `paxName`, `doj`, and `trainName` with getters/setters. |
| `BookingController` | `com.irctc.controller` | Spring MVC `@Controller` binding form data into `Booking` via `@ModelAttribute`. |

* **`Booking`**
  * Defines a no-arg constructor (prints `"Booking.Booking()"` when Spring instantiates it) and standard getters/setters matching the form field names.
* **`BookingController`**
  * Annotated with `@Controller`.
  * `bookTicket(@ModelAttribute Booking booking)` (`@PostMapping("/bookTicket")`, `@ResponseBody`) prints all five booking fields to the console and returns `"Ticket Booked "`.

## Step 4: Configure `web.xml`, `booking-status-servlet.xml`, and `index.jsp`

1. **`src/main/webapp/WEB-INF/web.xml`**: Registers `org.springframework.web.servlet.DispatcherServlet` with `<servlet-name>booking-status</servlet-name>` and maps it to `<url-pattern>/</url-pattern>`.
2. **`src/main/webapp/WEB-INF/booking-status-servlet.xml`**: Configures `RequestMappingHandlerMapping`, `InternalResourceViewResolver` (`prefix="/WEB-INF/views/"`, `suffix=".jsp"`), and `<context:component-scan base-package="com.irctc" />`.
3. **`src/main/webapp/index.jsp`**: Renders the IRCTC Ticket Booking form posting `from`, `to`, `paxName`, `doj`, and `trainName` to `bookTicket`.

---

## Project Structure

```text
railway-pnr-status-checker
├── src
│   └── main
│       ├── java
│       │   └── com
│       │       └── irctc
│       │           ├── controller
│       │           │   └── BookingController.java
│       │           └── model
│       │               └── Booking.java
│       └── webapp
│           ├── META-INF
│           │   └── MANIFEST.MF
│           ├── WEB-INF
│           │   ├── booking-status-servlet.xml
│           │   └── web.xml
│           └── index.jsp
├── pom.xml
└── README.md
```

## How It Works

1. **Open Booking Form**
   * Requesting `http://localhost:8080/railway-pnr-status-checker/` loads `index.jsp`.
2. **Submit `POST /bookTicket`**
   * Submitting the form sends `from`, `to`, `paxName`, `doj`, and `trainName` to `booking-status` `DispatcherServlet`.
3. **Bind via `@ModelAttribute` & Respond**
   * Spring creates a `Booking` object (`Booking.Booking()`), populates its properties via setters, passes it to `BookingController.bookTicket(...)`, logs the values, and returns `"Ticket Booked "`.

---

## Run the Project

1. In Eclipse, ensure **Apache Tomcat v10.1** is configured under **Window >> Preferences >> Server >> Runtime Environments** (Tomcat 9 or older will not work with Spring 6).
2. Right-click the `railway-pnr-status-checker` project >> **Run As >> Run on Server**.
3. Select **Apache Tomcat v10.1 Server** and click **Finish**.
4. Open `http://localhost:8080/railway-pnr-status-checker/` in your browser, fill out the journey details, and click **BOOK TICKET**.

*(Optional CLI build)*: Run `mvn clean package` and deploy `target/railway-pnr-status-checker.war` to `<tomcat-10.1>/webapps/`.

### Output

**Browser (`POST /bookTicket`):**

```text
Ticket Booked 
```

**Tomcat Console (example input):**

```text
Booking.Booking()
From Station: Bengaluru
To Station: New Delhi
Passenger Name: Alpha
Date of Journey: 2026-12-01
Train Name: Karnataka Express
```

## Clone the Project Locally

1. Open a terminal and run:
   ```bash
   git clone https://github.com/hiaadityahere/spring-framework-projects.git
   cd spring-framework-projects/20-spring-web-mvc/10-ways-to-send-data-from-client-to-server/20-model-attribute/railway-pnr-status-checker/railway-pnr-status-checker
   ```
2. Open Eclipse and go to **File >> Import >> Maven >> Existing Maven Projects >> Next**.
3. Click **Browse**, select the inner `railway-pnr-status-checker` project folder, and click **Finish**.
4. Wait for Maven to download the dependencies, or right-click the project >> **Maven >> Update Project** (Alt+F5).
5. Ensure **Apache Tomcat v10.1** is configured in Eclipse, then right-click the project >> **Run As >> Run on Server**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
