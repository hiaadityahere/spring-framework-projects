# Zepto Order Status (Returning JSP Views from Controller)

This Spring Web MVC web application demonstrates **returning JSP view names from a `@Controller`** via **`InternalResourceViewResolver`** and passing dynamic data from the controller to the view using **`Model`**.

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

* **Returning a View Name (without `@ResponseBody`)**: Returning `"order-status"` tells `DispatcherServlet` to look up `/WEB-INF/views/order-status.jsp` using `InternalResourceViewResolver` (`prefix="/WEB-INF/views/"`, `suffix=".jsp"`).
* **Passing Data via `Model`**: Attributes added with `model.addAttribute(key, value)` are exposed to the JSP view and rendered using Expression Language (`${orderId}`, `${productName}`, `${orderTime}`, `${orderStatus}`, `${remarks}` with `isELIgnored="false"`).
* **Protected Views under `/WEB-INF/views/`**: Placing `order-status.jsp` inside `WEB-INF` prevents direct URL access so it is only rendered through the Spring controller.

---

## Step 1: Create the Maven Project

Standard Maven Webapp Setup with these values:

| Field | Value |
|---|---|
| Archetype | `maven-archetype-webapp` |
| Group Id | `order` |
| Artifact Id | `order-status` |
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
| `OrderController` | `com.zepto.controller` | Spring MVC `@Controller` populating `Model` and returning the `"order-status"` view name. |

* **`OrderController`**
  * Annotated with `@Controller`.
  * `orderStatus(@RequestParam("orderId") String orderId, @RequestParam("productName") String productName, Model model)` (`@GetMapping("orderStatus")`) adds `orderId`, `productName`, `orderTime` (`LocalDateTime.now()`), `orderStatus` (`"PLACED"`), and `remarks` (`"Your order is on the way, Please wait for 13 min."`) to `model` and returns `"order-status"`.

## Step 4: Configure `web.xml`, `order-status-servlet.xml`, and JSP Views

1. **`src/main/webapp/WEB-INF/web.xml`**: Registers `org.springframework.web.servlet.DispatcherServlet` with `<servlet-name>order-status</servlet-name>` and maps it to `<url-pattern>/</url-pattern>`.
2. **`src/main/webapp/WEB-INF/order-status-servlet.xml`**: Configures `RequestMappingHandlerMapping`, `InternalResourceViewResolver` (`prefix="/WEB-INF/views/"`, `suffix=".jsp"`), and `<context:component-scan base-package="com.zepto" />`.
3. **JSP Views**:
   * `src/main/webapp/index.jsp`: Zepto Track Your Order form (`GET orderStatus`) accepting `orderId` and `productName`.
   * `src/main/webapp/WEB-INF/views/order-status.jsp` (`isELIgnored="false"`): Renders the order card using `${orderId}`, `${productName}`, `${orderTime}`, `${orderStatus}`, and `${remarks}`.

---

## Project Structure

```text
order-status
├── src
│   └── main
│       ├── java
│       │   └── com
│       │       └── zepto
│       │           └── controller
│       │               └── OrderController.java
│       └── webapp
│           ├── META-INF
│           │   └── MANIFEST.MF
│           ├── WEB-INF
│           │   ├── views
│           │   │   └── order-status.jsp
│           │   ├── order-status-servlet.xml
│           │   └── web.xml
│           └── index.jsp
├── pom.xml
└── README.md
```

## How It Works

1. **Open Order Tracking Form (`index.jsp`)**
   * Requesting `http://localhost:8080/order-status/` renders the form.
2. **Submit `GET /orderStatus`**
   * Submitting `orderId` and `productName` invokes `OrderController.orderStatus(...)`.
3. **Resolve & Render JSP View**
   * `OrderController` populates `Model` and returns `"order-status"`. `InternalResourceViewResolver` resolves `/WEB-INF/views/order-status.jsp` and renders the order status page.

---

## Run the Project

1. In Eclipse, ensure **Apache Tomcat v10.1** is configured under **Window >> Preferences >> Server >> Runtime Environments** (Tomcat 9 or older will not work with Spring 6).
2. Right-click the `order-status` project >> **Run As >> Run on Server**.
3. Select **Apache Tomcat v10.1 Server** and click **Finish**.
4. Open `http://localhost:8080/order-status/` in your browser, enter an Order ID and Product Name, and click **Check Order Status**.

*(Optional CLI build)*: Run `mvn clean package` and deploy `target/order-status.war` to `<tomcat-10.1>/webapps/`.

### Output

**Browser (`order-status.jsp`):**

Displays the Zepto Order Details card with:
* Order ID: `<entered orderId>`
* Product Name: `<entered productName>`
* Order Time: `<LocalDateTime.now()>`
* Order Status: `PLACED`
* Order Remarks: `Your order is on the way, Please wait for 13 min.`

## Clone the Project Locally

1. Open a terminal and run:
   ```bash
   git clone https://github.com/hiaadityahere/spring-framework-projects.git
   cd spring-framework-projects/20-spring-web-mvc/20-returning-views-from-controller/order-status/order-status
   ```
2. Open Eclipse and go to **File >> Import >> Maven >> Existing Maven Projects >> Next**.
3. Click **Browse**, select the inner `order-status` project folder, and click **Finish**.
4. Wait for Maven to download the dependencies, or right-click the project >> **Maven >> Update Project** (Alt+F5).
5. Ensure **Apache Tomcat v10.1** is configured in Eclipse, then right-click the project >> **Run As >> Run on Server**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
