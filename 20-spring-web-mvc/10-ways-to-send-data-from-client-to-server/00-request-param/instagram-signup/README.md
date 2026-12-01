# Instagram Signup (Spring Web MVC `POST` & `@RequestParam`)

This Spring Web MVC web application demonstrates handling HTML form **`POST`** submissions using **`@PostMapping`** and binding form fields in a controller with **`@RequestParam`**.

## Tech Stack

* Java 17
* Maven
* Spring Web MVC 6.1.21
* Apache Tomcat 10.1
* JSP / HTML
* Eclipse IDE

## Prerequisites

* Java 17
* Maven
* Apache Tomcat 10.1 (required for Spring 6 / Jakarta EE `jakarta.servlet`)
* Eclipse IDE (for Enterprise Java and Web Developers)
* Git

## Concept

* **HTTP `POST` with `@PostMapping`**: Handles form submissions sent via `method="post"` (`<form action="signup" method="post">`), keeping form fields in the request body rather than the URL query string.
* **`@RequestParam`**: Binds incoming HTML `<input name="...">` form parameters (`firstName`, `lastName`, `username`, `email`) directly to controller method arguments.
* **`DispatcherServlet` & `@ResponseBody`**: Routes `/signup` to `SignupController.doSignup(...)` and returns `"Your account has been created"` directly in the HTTP response.

---

## Step 1: Create the Maven Project

Standard Maven Webapp Setup with these values:

| Field | Value |
|---|---|
| Archetype | `maven-archetype-webapp` |
| Group Id | `instagram` |
| Artifact Id | `instagram-signup` |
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
| `SignupController` | `com.ig.controller` | Spring MVC `@Controller` handling `/signup` POST requests and reading form inputs. |

* **`SignupController`**
  * Annotated with `@Controller`.
  * `doSignup(...)` (`@PostMapping("signup")`, `@ResponseBody`) binds `firstName`, `lastName`, `username`, and `email` via `@RequestParam`, prints them to the console, and returns `"Your account has been created"`.

## Step 4: Configure `web.xml`, `ig-signup-servlet.xml`, and `index.jsp`

1. **`src/main/webapp/WEB-INF/web.xml`**: Registers `org.springframework.web.servlet.DispatcherServlet` with `<servlet-name>ig-signup</servlet-name>` and maps it to `<url-pattern>/</url-pattern>`.
2. **`src/main/webapp/WEB-INF/ig-signup-servlet.xml`**: Configures `RequestMappingHandlerMapping`, `InternalResourceViewResolver` (`prefix="/WEB-INF/views/"`, `suffix=".jsp"`), and `<context:component-scan base-package="com.ig" />`.
3. **`src/main/webapp/index.jsp`**: Renders the signup HTML form posting `firstName`, `lastName`, `username`, and `email` to `signup`.

---

## Project Structure

```text
instagram-signup
├── src
│   └── main
│       ├── java
│       │   └── com
│       │       └── ig
│       │           └── controller
│       │               └── SignupController.java
│       └── webapp
│           ├── META-INF
│           │   └── MANIFEST.MF
│           ├── WEB-INF
│           │   ├── ig-signup-servlet.xml
│           │   └── web.xml
│           └── index.jsp
├── pom.xml
└── README.md
```

## How It Works

1. **Client Opens Signup Form**
   * Requesting `http://localhost:8080/instagram-signup/` renders `index.jsp` with the signup form.
2. **Form Submits `POST /signup`**
   * Submitting the form sends `firstName`, `lastName`, `username`, and `email` in the `POST` body to `ig-signup` `DispatcherServlet`.
3. **Bind Parameters & Respond**
   * Spring invokes `SignupController.doSignup(...)`, binds all four `@RequestParam` fields, prints them to the Tomcat console, and returns `"Your account has been created"` to the browser.

---

## Run the Project

1. In Eclipse, ensure **Apache Tomcat v10.1** is configured under **Window >> Preferences >> Server >> Runtime Environments** (Tomcat 9 or older will not work with Spring 6).
2. Right-click the `instagram-signup` project >> **Run As >> Run on Server**.
3. Select **Apache Tomcat v10.1 Server** and click **Finish**.
4. Open `http://localhost:8080/instagram-signup/` in your browser, fill out the form, and click **Create Account**.

*(Optional CLI build)*: Run `mvn clean package` and deploy `target/instagram-signup.war` to `<tomcat-10.1>/webapps/`.

### Output

**Browser (`/signup`):**

```text
Your account has been created
```

**Tomcat Console (example input):**

```text
First Name : Alpha
Last Name : Beta
Username : alphabeta
Email : alpha@example.com
```

## Clone the Project Locally

1. Open a terminal and run:
   ```bash
   git clone https://github.com/hiaadityahere/spring-framework-projects.git
   cd spring-framework-projects/20-spring-web-mvc/10-ways-to-send-data-from-client-to-server/00-request-param/instagram-signup
   ```
2. Open Eclipse and go to **File >> Import >> Maven >> Existing Maven Projects >> Next**.
3. Click **Browse**, select the `instagram-signup` project folder, and click **Finish**.
4. Wait for Maven to download the dependencies, or right-click the project >> **Maven >> Update Project** (Alt+F5).
5. Ensure **Apache Tomcat v10.1** is configured in Eclipse, then right-click the project >> **Run As >> Run on Server**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
