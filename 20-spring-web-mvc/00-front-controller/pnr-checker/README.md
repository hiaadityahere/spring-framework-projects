# IRCTC PNR Checker (Spring Web MVC Front Controller)

This Spring Web MVC web application demonstrates how **`DispatcherServlet`** acts as the **Front Controller**, routing HTTP `GET` requests from `index.jsp` to `@Controller` handler methods in `PnrChecker`.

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

* **Front Controller (`DispatcherServlet`)**: Configured in `web.xml` to intercept all incoming requests (`/`), delegate them to matching controller methods via `RequestMappingHandlerMapping`, and return responses.
* **`@Controller` & `@GetMapping`**: Maps HTTP `GET` paths (`/checkPnr` and `/validateCaptcha`) to Java handler methods.
* **`@ResponseBody`**: Writes the method's `String` return value directly to the HTTP response body instead of resolving a JSP view.

---

## Step 1: Create the Maven Project

Standard Maven Webapp Setup with these values:

| Field | Value |
|---|---|
| Archetype | `maven-archetype-webapp` |
| Group Id | `irctc` |
| Artifact Id | `pnr-checker` |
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
| `PnrChecker` | `com.irctc.pnr.checker` | Spring MVC `@Controller` handling `/checkPnr` and `/validateCaptcha` GET requests. |

* **`PnrChecker`**
  * Annotated with `@Controller`.
  * `checkPNR()` (`@GetMapping("/checkPnr")`, `@ResponseBody`) logs to the console and returns a dummy IRCTC PNR status block.
  * `captcha()` (`@GetMapping("/validateCaptcha")`, `@ResponseBody`) logs to the console and returns `"captcha validation done"`.

## Step 4: Configure `web.xml`, `pnr-check-servlet.xml`, and `index.jsp`

1. **`src/main/webapp/WEB-INF/web.xml`**: Registers `org.springframework.web.servlet.DispatcherServlet` with `<servlet-name>pnr-check</servlet-name>` and maps it to `<url-pattern>/</url-pattern>`.
2. **`src/main/webapp/WEB-INF/pnr-check-servlet.xml`**: Configures `RequestMappingHandlerMapping`, `InternalResourceViewResolver` (`prefix="/WEB-INF/views"`, `suffix=".jsp"`), and `<context:component-scan base-package="com.irctc.pnr.checker" />`.
3. **`src/main/webapp/index.jsp`**: Displays the IRCTC PNR Services landing page with links to `checkPnr` and `validateCaptcha`.

---

## Project Structure

```text
pnr-checker
├── src
│   └── main
│       ├── java
│       │   └── com
│       │       └── irctc
│       │           └── pnr
│       │               └── checker
│       │                   └── PnrChecker.java
│       └── webapp
│           ├── META-INF
│           │   └── MANIFEST.MF
│           ├── WEB-INF
│           │   ├── pnr-check-servlet.xml
│           │   └── web.xml
│           └── index.jsp
├── pom.xml
└── README.md
```

## How It Works

1. **Client Opens Landing Page**
   * Requesting `http://localhost:8080/pnr-checker/` renders `index.jsp` with **Check PNR Status** (`checkPnr`) and **Validate Captcha** (`validateCaptcha`) buttons.
2. **`DispatcherServlet` Intercepts Action URLs**
   * Clicking either button sends a `GET` request (`/checkPnr` or `/validateCaptcha`) to the `pnr-check` `DispatcherServlet`.
3. **Handler Mapping & Response**
   * Spring routes the request to `PnrChecker.checkPNR()` or `PnrChecker.captcha()`, logs to the Tomcat console, and writes the `@ResponseBody` text directly to the browser.

---

## Run the Project

1. In Eclipse, ensure **Apache Tomcat v10.1** is configured under **Window >> Preferences >> Server >> Runtime Environments** (Tomcat 9 or older will not work with Spring 6).
2. Right-click the `pnr-checker` project >> **Run As >> Run on Server**.
3. Select **Apache Tomcat v10.1 Server** and click **Finish**.
4. Open `http://localhost:8080/pnr-checker/` in your browser and click **Check PNR Status** or **Validate Captcha**.

*(Optional CLI build)*: Run `mvn clean package` and deploy `target/pnr-checker.war` to `<tomcat-10.1>/webapps/`.

### Output

**Browser (`/checkPnr`):**

```text
IRCTC PNR STATUS
----------------------------
PNR Number      : 4567891230
Train Number    : 12627
Train Name      : Karnataka Express
Journey Date    : 25-Nov-2026
From            : BENGALURU (SBC)
To              : NEW DELHI (NDLS)
Passenger Name  : Dummy Passenger

Booking Status  : WL/25
Current Status  : CNF/B2/45
Coach           : B2
Seat Number     : 45
Berth Type      : LOWER

Chart Status    : PREPARED

Status          : CONFIRMED
----------------------------
This is a dummy PNR response for testing.
```

**Browser (`/validateCaptcha`):**

```text
captcha validation done
```

**Tomcat Console:**

```text
PNRController.checkPNR()...................
PNRController.captcha()!!!!!!!!!!!!!!!!!!!!!!!!!!!1
```

## Clone the Project Locally

1. Open a terminal and run:
   ```bash
   git clone https://github.com/hiaadityahere/spring-framework-projects.git
   cd spring-framework-projects/20-spring-web-mvc/00-front-controller/pnr-checker
   ```
2. Open Eclipse and go to **File >> Import >> Maven >> Existing Maven Projects >> Next**.
3. Click **Browse**, select the `pnr-checker` project folder, and click **Finish**.
4. Wait for Maven to download the dependencies, or right-click the project >> **Maven >> Update Project** (Alt+F5).
5. Ensure **Apache Tomcat v10.1** is configured in Eclipse, then right-click the project >> **Run As >> Run on Server**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
