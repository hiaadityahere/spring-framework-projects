# Amazon Order Management and Tracking System (Spring Web MVC `GET` & `POST`)

This Spring Web MVC web application demonstrates building a multi-endpoint order workflow using **`@GetMapping`**, **`@PostMapping`**, **`@RequestParam`**, and **`@ResponseBody`** backed by an in-memory `Map<String, Order>`.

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

* **Combining `GET` and `POST` Endpoints**:
  * **`@PostMapping`** (`order/place`, `order/cancel`): Handles state-changing form submissions sent in the HTTP request body.
  * **`@GetMapping`** (`order/track`, `orders/all`): Handles read-only requests via URL query parameters (`?orderId=ORD-101`) or direct links.
* **`@RequestParam` & `@ResponseBody`**: Binds HTML form and query parameters to controller method arguments and writes plain-text responses directly to the HTTP response body.
* **In-Memory Store (`HashMap`)**: `OrderController` stores `Order` instances in `Map<String, Order>` during the server lifecycle and auto-generates sequential IDs (`ORD-101`, `ORD-102`, ...).

---

## Step 1: Create the Maven Project

Standard Maven Webapp Setup with these values:

| Field | Value |
|---|---|
| Archetype | `maven-archetype-webapp` |
| Group Id | `amazon` |
| Artifact Id | `amazon-order-management-and-tracking-system` |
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
| `Order` | `com.amazon.model` | Model class representing an order with auto-generated `ORD-101+` IDs and status (`"Placed"` / `"Cancelled"`). |
| `OrderController` | `com.amazon.controller` | Spring MVC `@Controller` exposing place, track, view-all, and cancel endpoints. |

* **`Order`**
  * Uses `private static int nextOrderId = 101` to assign `"ORD-" + nextOrderId++` on each new order.
  * Stores `orderId`, `customerName`, `productName`, `quantity`, and `orderStatus` (initialized to `"Placed"`).
* **`OrderController`**
  * Annotated with `@Controller` and maintains `private final Map<String, Order> orders = new HashMap<>();`.
  * `placeOrder(...)` (`@PostMapping("order/place")`): Creates an `Order`, saves it in `orders`, logs it to the console, and returns `"Order Placed Successfully with Order ID: <orderId>"`.
  * `trackOrder(...)` (`@GetMapping("order/track")`): Looks up `orderId` and returns `"Order not found!"` or the order details.
  * `viewAllOrder()` (`@GetMapping("orders/all")`): Returns `"No orders available!"` or lists all orders stored in `orders`.
  * `cancelOrder(...)` (`@PostMapping("order/cancel")`): Checks existence and whether status is already `"Cancelled"`, then updates status to `"Cancelled"` and returns `"Order cancelled Successfully"`.

## Step 4: Configure `web.xml`, `amazon-order-servlet.xml`, and `index.jsp`

1. **`src/main/webapp/WEB-INF/web.xml`**: Registers `org.springframework.web.servlet.DispatcherServlet` with `<servlet-name>amazon-order</servlet-name>` and maps it to `<url-pattern>/</url-pattern>`.
2. **`src/main/webapp/WEB-INF/amazon-order-servlet.xml`**: Configures `RequestMappingHandlerMapping`, `InternalResourceViewResolver` (`prefix="/WEB-INF/views"`, `suffix=".jsp"`), and `<context:component-scan base-package="com.amazon" />`.
3. **`src/main/webapp/index.jsp`**: Renders a 4-card dashboard with forms/links for **Place an Order** (`POST order/place`), **Track Your Order** (`GET order/track`), **View All Orders** (`GET orders/all`), and **Cancel an Order** (`POST order/cancel`).

---

## Project Structure

```text
amazon-order-management-and-tracking-system
├── src
│   └── main
│       ├── java
│       │   └── com
│       │       └── amazon
│       │           ├── controller
│       │           │   └── OrderController.java
│       │           └── model
│       │               └── Order.java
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

1. **Open Dashboard**
   * Requesting `http://localhost:8080/amazon-order/` loads `index.jsp`.
2. **Place Order (`POST order/place`)**
   * Submitting `customerName`, `productName`, and `quantity` creates `ORD-101` in `orders` with status `"Placed"`.
3. **Track / View Orders (`GET order/track`, `GET orders/all`)**
   * Submitting an Order ID or clicking **View All Orders** retrieves order details from the in-memory `HashMap`.
4. **Cancel Order (`POST order/cancel`)**
   * Submitting an existing Order ID sets its `orderStatus` to `"Cancelled"`.

---

## Run the Project

> **Note (Modified URL & Context Root):** For testing purposes, the URL was changed from the `pom.xml` default (`http://localhost:8080/amazon-order-management-and-tracking-system/`) to **`http://localhost:8080/amazon-order/`**.
>
> Because `.settings/` is excluded by `.gitignore`, a fresh clone defaults to `/amazon-order-management-and-tracking-system/`. To use the new URL without getting a `404` error, update the Context Root in Eclipse:
> 1. Right-click the `amazon-order-management-and-tracking-system` project >> **Properties**.
> 2. Select **Web Project Settings**.
> 3. Change **Context root** to `amazon-order`.
> 4. Click **Apply and Close**.
> 5. If the project was already added to Tomcat, remove and re-add it (or clean the Tomcat server) before running.

1. In Eclipse, ensure **Apache Tomcat v10.1** is configured under **Window >> Preferences >> Server >> Runtime Environments** (Tomcat 9 or older will not work with Spring 6) and set the **Context root** to `amazon-order` using the steps above.
2. Right-click the `amazon-order-management-and-tracking-system` project >> **Run As >> Run on Server**.
3. Select **Apache Tomcat v10.1 Server** and click **Finish**.
4. Open `http://localhost:8080/amazon-order/` in your browser to place, track, view, and cancel orders.

*(Optional CLI build)*: Run `mvn clean package` and deploy the WAR as `amazon-order.war` to `<tomcat-10.1>/webapps/`.

### Output

**Browser (`POST order/place`):**

```text
Order Placed Successfully with Order ID: ORD-101
```

**Browser (`GET order/track?orderId=ORD-101`):**

```text
Order ID: ORD-101
Customer Name: Alpha
Product Name: Laptop E1
Quantity: 1
Order Status: Placed
```

**Browser (`POST order/cancel`):**

```text
Order cancelled Successfully
```

**Tomcat Console (on place):**

```text
========== ORDER PLACED ==========
Order ID      : ORD-101
Customer Name : Alpha
Product Name  : Laptop E1
Quantity      : 1
Order Status      : Placed
==================================
```

## Clone the Project Locally

1. Open a terminal and run:
   ```bash
   git clone https://github.com/hiaadityahere/spring-framework-projects.git
   cd spring-framework-projects/20-spring-web-mvc/10-ways-to-send-data-from-client-to-server/00-request-param/amazon-order-management-and-tracking-system
   ```
2. Open Eclipse and go to **File >> Import >> Maven >> Existing Maven Projects >> Next**.
3. Click **Browse**, select the `amazon-order-management-and-tracking-system` project folder, and click **Finish**.
4. Wait for Maven to download the dependencies, or right-click the project >> **Maven >> Update Project** (Alt+F5).
5. Change the **Context root** to `amazon-order` (**Right-click project >> Properties >> Web Project Settings >> Context root** -> `amazon-order` -> **Apply and Close**) so `http://localhost:8080/amazon-order/` works without a `404` error.
6. Ensure **Apache Tomcat v10.1** is configured in Eclipse, then right-click the project >> **Run As >> Run on Server**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
