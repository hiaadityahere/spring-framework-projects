# Rapido Ride Booking (Spring Web MVC `@ModelAttribute`, `Model` & JSP Views)

This Spring Web MVC web application demonstrates a multi-page ride booking flow combining **`@ModelAttribute`** form binding, **`Model`** attributes, and **`InternalResourceViewResolver`** rendering JSP views under `/WEB-INF/views/`.

## Tech Stack

* Java 17
* Maven
* Spring Web MVC 6.1.21
* Apache Tomcat 10.1
* JSP / EL / HTML / CSS
* Eclipse IDE

## Prerequisites

* Java 17
* Maven
* Apache Tomcat 10.1 (required for Spring 6 / Jakarta EE `jakarta.servlet`)
* Eclipse IDE (for Enterprise Java and Web Developers)
* Git

## Concept

* **View Navigation (`InternalResourceViewResolver`)**: Controller methods return logical view names (`"booking-page"`, `"booking-confirmation"`) without `@ResponseBody`, which Spring resolves to `/WEB-INF/views/<name>.jsp`.
* **`@ModelAttribute`**: Binds HTML form inputs (`mobile`, `source`, `destination`, `rideType`, `amount`) into a `BookingRequest` object.
* **`Model` & JSP EL (`${...}`)**: Controller adds response data (`riderName`, `carNo`, `eta`, `otp`) to `Model`, and `booking-confirmation.jsp` (`isELIgnored="false"`) renders them dynamically.

---

## Step 1: Create the Maven Project

Standard Maven Webapp Setup with these values:

| Field | Value |
|---|---|
| Archetype | `maven-archetype-webapp` |
| Group Id | `rapido` |
| Artifact Id | `rapido-booking` |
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
| `BookingRequest` | `com.rapido.request` | Request POJO holding `mobile`, `source`, `destination`, `rideType`, and `amount`. |
| `BookingController` | `com.rapido.controller` | Spring MVC `@Controller` serving the booking form and processing ride bookings. |

* **`BookingRequest`**
  * Holds `mobile`, `source`, `destination`, `rideType`, and `amount` with getters and setters matching the form fields in `booking-page.jsp`.
* **`BookingController`**
  * Annotated with `@Controller`.
  * `showBookPage()` (`@GetMapping("showBookingPage")`) returns `"booking-page"`.
  * `acceptBooking(@ModelAttribute BookingRequest bookingRequest, Model model)` (`@PostMapping("bookRide")`) logs the request fields, generates a random 2-digit `eta` and 6-digit `otp`, sets `riderName` (`"Alpha"`), `carNo` (`"KA05 MX1234"`), `eta`, and `otp` on `model`, and returns `"booking-confirmation"`.

## Step 4: Configure `web.xml`, `booking-servlet.xml`, and JSP Views

1. **`src/main/webapp/WEB-INF/web.xml`**: Registers `org.springframework.web.servlet.DispatcherServlet` with `<servlet-name>booking</servlet-name>` and maps it to `<url-pattern>/</url-pattern>`.
2. **`src/main/webapp/WEB-INF/booking-servlet.xml`**: Configures `RequestMappingHandlerMapping`, `InternalResourceViewResolver` (`prefix="/WEB-INF/views/"`, `suffix=".jsp"`), and `<context:component-scan base-package="com.rapido" />`.
3. **JSP Views**:
   * `src/main/webapp/index.jsp`: Landing page linking to `showBookingPage`.
   * `src/main/webapp/WEB-INF/views/booking-page.jsp`: Ride booking form posting to `bookRide`.
   * `src/main/webapp/WEB-INF/views/booking-confirmation.jsp`: Displays `${riderName}`, `${carNo}`, `${eta}`, and `${otp}` (`isELIgnored="false"`).

---

## Project Structure

```text
rapido-project
├── src
│   └── main
│       ├── java
│       │   └── com
│       │       └── rapido
│       │           ├── controller
│       │           │   └── BookingController.java
│       │           └── request
│       │               └── BookingRequest.java
│       └── webapp
│           ├── META-INF
│           │   └── MANIFEST.MF
│           ├── WEB-INF
│           │   ├── views
│           │   │   ├── booking-confirmation.jsp
│           │   │   └── booking-page.jsp
│           │   ├── booking-servlet.xml
│           │   └── web.xml
│           └── index.jsp
├── pom.xml
└── README.md
```

## How It Works

1. **Open Landing Page (`index.jsp`)**
   * Clicking **Book Your Ride** sends `GET /showBookingPage`.
2. **Render Booking Form (`booking-page.jsp`)**
   * `BookingController.showBookPage()` returns `"booking-page"`, resolved to `/WEB-INF/views/booking-page.jsp`.
3. **Submit Ride Details (`POST /bookRide`)**
   * Submitting the form binds inputs into `BookingRequest` via `@ModelAttribute`, computes `eta` and `otp`, populates `Model`, and forwards to `/WEB-INF/views/booking-confirmation.jsp`.

---

## Run the Project

1. In Eclipse, ensure **Apache Tomcat v10.1** is configured under **Window >> Preferences >> Server >> Runtime Environments** (Tomcat 9 or older will not work with Spring 6).
2. Right-click the `rapido-booking` project >> **Run As >> Run on Server**.
3. Select **Apache Tomcat v10.1 Server** and click **Finish**.
4. Open `http://localhost:8080/rapido-booking/` in your browser, click **Book Your Ride**, fill in the form, and submit.

*(Optional CLI build)*: Run `mvn clean package` and deploy `target/rapido-booking.war` to `<tomcat-10.1>/webapps/`.

### Output

**Browser (`booking-confirmation.jsp`):**

Displays the confirmation card with:
* Driver Name: `Alpha`
* Vehicle Number: `KA05 MX1234`
* Arrival Time: `<2-digit ETA> Mins`
* Start Ride OTP: `<6-digit OTP>`

**Tomcat Console (example input):**

```text
Mobile: 9876543210
Source: Indiranagar
Destination: Koramangala
Ride Type: Bike
Amount: 120
```

## Clone the Project Locally

1. Open a terminal and run:
   ```bash
   git clone https://github.com/hiaadityahere/spring-framework-projects.git
   cd spring-framework-projects/20-spring-web-mvc/20-returning-views-from-controller/rapido-project
   ```
2. Open Eclipse and go to **File >> Import >> Maven >> Existing Maven Projects >> Next**.
3. Click **Browse**, select the `rapido-project` project folder, and click **Finish**.
4. Wait for Maven to download the dependencies, or right-click the project >> **Maven >> Update Project** (Alt+F5).
5. Ensure **Apache Tomcat v10.1** is configured in Eclipse, then right-click the project >> **Run As >> Run on Server**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
