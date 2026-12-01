# Food Delivery Order Tracker (Spring Web MVC `@PathVariable`)

This Spring Web MVC web application demonstrates extracting dynamic values directly from the URL path using **`@PathVariable`** and **`@RequestMapping`**.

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

* **`@PathVariable`**: Binds a URI template variable (`{orderId}` in `/orderStatus/{orderId}`) directly to a controller method parameter (`@PathVariable("orderId") String orderId`).
* **`@PathVariable` vs `@RequestParam`**: Instead of passing data as a query string (`?orderId=123456879`), `@PathVariable` reads values embedded inside clean URL segments (`/orderStatus/123456879`).
* **`@RequestMapping` & `@ResponseBody`**: Maps `GET /orderStatus/{orderId}` (`method = RequestMethod.GET`) to `deliveryStatus(...)` and returns plain text directly in the HTTP response.

---

## Step 1: Create the Maven Project

Standard Maven Webapp Setup with these values:

| Field | Value |
|---|---|
| Archetype | `maven-archetype-webapp` |
| Group Id | `delivery` |
| Artifact Id | `food-delivery-order-tracker` |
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
| `OrderController` | `com.foodie.controller` | Spring MVC `@Controller` handling `/orderStatus/{orderId}` GET requests via `@PathVariable`. |

* **`OrderController`**
  * Annotated with `@Controller`.
  * `deliveryStatus(@PathVariable("orderId") String orderId)` is mapped with `@RequestMapping(value = "/orderStatus/{orderId}", method = RequestMethod.GET)` and `@ResponseBody`.
  * Prints `Order ID: <orderId> is Processing` to the console and returns `"Your Order with Order ID: " + orderId + " is processing"`.

## Step 4: Configure `web.xml`, `delivery-tracker-servlet.xml`, and `index.jsp`

1. **`src/main/webapp/WEB-INF/web.xml`**: Registers `org.springframework.web.servlet.DispatcherServlet` with `<servlet-name>delivery-tracker</servlet-name>` and maps it to `<url-pattern>/</url-pattern>`.
2. **`src/main/webapp/WEB-INF/delivery-tracker-servlet.xml`**: Configures `RequestMappingHandlerMapping`, `InternalResourceViewResolver` (`prefix="/WEB-INF/views/"`, `suffix=".jsp"`), and `<context:component-scan base-package="com.foodie" />`.
3. **`src/main/webapp/index.jsp`**: Displays the Foodie landing page with a `<a href="orderStatus/123456879">Check Status</a>` link.

---

## Project Structure

```text
food-delivery-order-tracker
├── src
│   └── main
│       ├── java
│       │   └── com
│       │       └── foodie
│       │           └── controller
│       │               └── OrderController.java
│       └── webapp
│           ├── META-INF
│           │   └── MANIFEST.MF
│           ├── WEB-INF
│           │   ├── delivery-tracker-servlet.xml
│           │   └── web.xml
│           └── index.jsp
├── pom.xml
└── README.md
```

## How It Works

1. **Client Opens Home Page**
   * Requesting `http://localhost:8080/food-delivery-order-tracker/` renders `index.jsp` with the **Check Status** link.
2. **Navigate to Path-Variable URL**
   * Clicking **Check Status** sends `GET /orderStatus/123456879` to the `delivery-tracker` `DispatcherServlet`.
3. **Extract `@PathVariable` & Respond**
   * Spring extracts `123456879` into `orderId`, logs to the Tomcat console, and writes `"Your Order with Order ID: 123456879 is processing"` to the browser.

---

## Run the Project

1. In Eclipse, ensure **Apache Tomcat v10.1** is configured under **Window >> Preferences >> Server >> Runtime Environments** (Tomcat 9 or older will not work with Spring 6).
2. Right-click the `food-delivery-order-tracker` project >> **Run As >> Run on Server**.
3. Select **Apache Tomcat v10.1 Server** and click **Finish**.
4. Open `http://localhost:8080/food-delivery-order-tracker/` in your browser and click **Check Status** (or visit `http://localhost:8080/food-delivery-order-tracker/orderStatus/123456879`).

*(Optional CLI build)*: Run `mvn clean package` and deploy `target/food-delivery-order-tracker.war` to `<tomcat-10.1>/webapps/`.

### Output

**Browser (`/orderStatus/123456879`):**

```text
Your Order with Order ID: 123456879 is processing
```

**Tomcat Console:**

```text
Order ID: 123456879 is Processing
```

## Clone the Project Locally

1. Open a terminal and run:
   ```bash
   git clone https://github.com/hiaadityahere/spring-framework-projects.git
   cd spring-framework-projects/20-spring-web-mvc/10-ways-to-send-data-from-client-to-server/10-path-variable/food-delivery-order-tracker
   ```
2. Open Eclipse and go to **File >> Import >> Maven >> Existing Maven Projects >> Next**.
3. Click **Browse**, select the `food-delivery-order-tracker` project folder, and click **Finish**.
4. Wait for Maven to download the dependencies, or right-click the project >> **Maven >> Update Project** (Alt+F5).
5. Ensure **Apache Tomcat v10.1** is configured in Eclipse, then right-click the project >> **Run As >> Run on Server**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
