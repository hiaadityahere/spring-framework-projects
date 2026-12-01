# Amazon Order Status (Spring Web MVC `GET` & `@RequestParam`)

This Spring Web MVC web application demonstrates handling HTML form **`GET`** submissions using **`@GetMapping`** and reading query string parameters in a controller with **`@RequestParam`**.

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

* **HTTP `GET` with `@GetMapping`**: Submits the HTML form with `method="get"` (`<form action="order-status" method="get">`), appending the form parameter to the URL query string (e.g., `/order-status?orderId=ORD-123456789`).
* **`@RequestParam`**: Binds the `orderId` query parameter from the request URL to the `String orderId` argument in `OrderStatusController.orderStatus(...)`.
* **`DispatcherServlet` & `@ResponseBody`**: Routes `/order-status` to `OrderStatusController` and writes the status string directly to the HTTP response body.

---

## Step 1: Create the Maven Project

Standard Maven Webapp Setup with these values:

| Field | Value |
|---|---|
| Archetype | `maven-archetype-webapp` |
| Group Id | `amazon` |
| Artifact Id | `amazon-order` |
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
| `OrderStatusController` | `com.amazon.controller` | Spring MVC `@Controller` handling `/order-status` GET requests and checking `orderId`. |

* **`OrderStatusController`**
  * Annotated with `@Controller`.
  * `orderStatus(@RequestParam("orderId") String orderId)` (`@GetMapping("order-status")`, `@ResponseBody`) checks if `orderId.startsWith("ORD-1")`:
    * If true, sets status to `"Order Placed"`.
    * Otherwise, sets status to `"Order is Preparing and will place by today's evening"`.
  * Prints `currentStatus` to the console and returns it as the HTTP response.

## Step 4: Configure `web.xml`, `amazon-order-servlet.xml`, and `index.jsp`

1. **`src/main/webapp/WEB-INF/web.xml`**: Registers `org.springframework.web.servlet.DispatcherServlet` with `<servlet-name>amazon-order</servlet-name>` and maps it to `<url-pattern>/</url-pattern>`.
2. **`src/main/webapp/WEB-INF/amazon-order-servlet.xml`**: Configures `RequestMappingHandlerMapping`, `InternalResourceViewResolver` (`prefix="/WEB-INF/views"`, `suffix=".jsp"`), and `<context:component-scan base-package="com.amazon" />`.
3. **`src/main/webapp/index.jsp`**: Displays the Amazon Order Tracking page with a `GET` form submitting `orderId` to `order-status`.

---

## Project Structure

```text
amazon-order
├── src
│   └── main
│       ├── java
│       │   └── com
│       │       └── amazon
│       │           └── controller
│       │               └── OrderStatusController.java
│       └── webapp
│           ├── META-INF
│           │   └── MANIFEST.MF
│           ├── WEB-INF
│           │   ├── amazon-order-servlet.xml
│           │   └── web.xml
│           └── index.jsp
├── pom.xml
└── README.md
```

## How It Works

1. **Client Opens Order Tracking Page**
   * Requesting `http://localhost:8080/amazon-order1/` renders `index.jsp` with the **Track Your Order** form.
2. **Form Submits `GET /order-status`**
   * Submitting an Order ID sends a `GET` request (such as `/order-status?orderId=ORD-123456789`) to the `amazon-order` `DispatcherServlet`.
3. **Bind Parameter & Respond**
   * Spring calls `OrderStatusController.orderStatus(...)`, binds `orderId` via `@RequestParam`, evaluates the prefix check, prints the status to the Tomcat console, and returns it to the browser.

---

## Run the Project

> **Note (Modified URL & Context Root):** For testing purposes (and to avoid URL conflicts with `amazon-order-management-and-tracking-system` on the same Tomcat server), the URL was changed from the `pom.xml` default (`http://localhost:8080/amazon-order/`) to **`http://localhost:8080/amazon-order1/`**.
>
> Because `.settings/` is excluded by `.gitignore`, a fresh clone defaults to `/amazon-order/`. To use the new URL without getting a `404` error, update the Context Root in Eclipse:
> 1. Right-click the `amazon-order` project >> **Properties**.
> 2. Select **Web Project Settings**.
> 3. Change **Context root** to `amazon-order1`.
> 4. Click **Apply and Close**.
> 5. If the project was already added to Tomcat, remove and re-add it (or clean the Tomcat server) before running.

1. In Eclipse, ensure **Apache Tomcat v10.1** is configured under **Window >> Preferences >> Server >> Runtime Environments** (Tomcat 9 or older will not work with Spring 6) and set the **Context root** to `amazon-order1` using the steps above.
2. Right-click the `amazon-order` project >> **Run As >> Run on Server**.
3. Select **Apache Tomcat v10.1 Server** and click **Finish**.
4. Open `http://localhost:8080/amazon-order1/` in your browser, enter an Order ID (e.g., `ORD-123456789` or `ORD-200`), and click **Check Order Status**.

*(Optional CLI build)*: Run `mvn clean package` and deploy the WAR as `amazon-order1.war` to `<tomcat-10.1>/webapps/`.

### Output

**Browser (`/order-status?orderId=ORD-123456789`):**

```text
Order Placed
```

**Browser (`/order-status?orderId=ORD-200`):**

```text
Order is Preparing and will place by today's evening
```

**Tomcat Console:**

```text
Order Placed
```

## Clone the Project Locally

1. Open a terminal and run:
   ```bash
   git clone https://github.com/hiaadityahere/spring-framework-projects.git
   cd spring-framework-projects/20-spring-web-mvc/10-ways-to-send-data-from-client-to-server/00-request-param/amazon-order
   ```
2. Open Eclipse and go to **File >> Import >> Maven >> Existing Maven Projects >> Next**.
3. Click **Browse**, select the `amazon-order` project folder, and click **Finish**.
4. Wait for Maven to download the dependencies, or right-click the project >> **Maven >> Update Project** (Alt+F5).
5. Change the **Context root** to `amazon-order1` (**Right-click project >> Properties >> Web Project Settings >> Context root** -> `amazon-order1` -> **Apply and Close**) so `http://localhost:8080/amazon-order1/` works without a `404` error.
6. Ensure **Apache Tomcat v10.1** is configured in Eclipse, then right-click the project >> **Run As >> Run on Server**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
