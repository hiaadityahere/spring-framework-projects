# Spring Managed Beans using Annotation Configuration (Order Flow)

This project demonstrates how to register and wire Spring-managed beans in a layered order flow (`OrderService` -> `OrderRepository`) using **stereotype annotations** (`@Component`, `@ComponentScan`, and `@Autowired`) without XML or manual `@Bean` methods.

## Tech Stack

* Java 17
* Maven
* Spring Context 6.1.21
* Eclipse IDE

## Prerequisites

* Java 17
* Maven
* Eclipse IDE
* Git

## Concept

* **`@Component`**: Marks a class as a Spring-managed bean so Spring automatically detects and instantiates it during component scanning.
* **`@ComponentScan`**: Tells Spring which base package (`com.flipkart`) to scan for `@Component` and `@Configuration` classes.
* **`@Autowired`**: Automatically injects required Spring-managed beans (`OrderRepository`) into `OrderService`'s constructor.
* **`Order` as a Domain Model**: Unlike `OrderService` and `OrderRepository`, `Order` is instantiated directly inside `placeOrder()` as per-order data.

---

## Step 1: Create the Maven Project

Standard Maven Setup with these values:

| Field | Value |
|---|---|
| Archetype | `maven-archetype-quickstart` 1.1 |
| Group Id | `order` |
| Artifact Id | `spring-managed-beans-using-annotation-based-configuration2` |
| Version | `0.0.1-SNAPSHOT` |
| Package | `com.flipkart` |

## Step 2: Add Dependencies

Add the dependency inside `<dependencies>` in `pom.xml`.

```xml
<dependency>
    <groupId>org.springframework</groupId>
    <artifactId>spring-context</artifactId>
    <version>6.1.21</version>
</dependency>
```

## Step 3: Create the Classes

| Class | Package | Purpose |
|---|---|---|
| `Order` | `com.flipkart.model` | Model class holding `orderId` and `productName`. |
| `OrderRepository` | `com.flipkart.repository` | `@Component` data layer bean that saves and displays an `Order`. |
| `OrderService` | `com.flipkart.service` | `@Component` service bean that creates an `Order` and calls `OrderRepository`. |
| `SpringConfig` | `com.flipkart.config` | Configuration class enabling `@ComponentScan(basePackages = "com.flipkart")`. |
| `App` | `com.flipkart` | Main class that starts the container, calls `placeOrder()`, and closes the context. |

* **`Order`**
  * Stores `orderId` and `productName` and prints them in `displayOrder()`.
* **`OrderRepository`**
  * Annotated with `@Component`; `saveOrder(Order order)` prints `Saving order to database...` and calls `order.displayOrder()`.
* **`OrderService`**
  * Annotated with `@Component` and uses `@Autowired` on its constructor to receive `OrderRepository` (and `SpringConfig`).
  * `placeOrder()` creates `Order("ORD-154", "Sony Camera Lens F-15")`, saves it via `orderRepository`, and logs completion.
* **`SpringConfig`**
  * Annotated with `@Configuration` and `@ComponentScan(basePackages = "com.flipkart")`.
* **`App`**
  * Boots `AnnotationConfigApplicationContext`, gets `OrderService.class`, invokes `placeOrder()`, and closes the context.

## Step 4: Enable Component Scanning

Annotate `SpringConfig` with `@Configuration` and `@ComponentScan(basePackages = "com.flipkart")` so Spring discovers `OrderRepository` and `OrderService` automatically.

---

## Project Structure

```text
spring-managed-beans-using-annotation-based-configuration2
├── src
│   ├── main
│   │   └── java
│   │       └── com
│   │           └── flipkart
│   │               ├── config
│   │               │   └── SpringConfig.java
│   │               ├── model
│   │               │   └── Order.java
│   │               ├── repository
│   │               │   └── OrderRepository.java
│   │               ├── service
│   │               │   └── OrderService.java
│   │               └── App.java
│   └── test
│       └── java
│           └── com
│               └── flipkart
│                   └── AppTest.java
├── pom.xml
└── README.md
```

## How It Works

1. **Scan Packages**
   * `AnnotationConfigApplicationContext(SpringConfig.class)` scans `com.flipkart` and registers `OrderRepository` and `OrderService` as Spring beans.
2. **Inject Dependencies**
   * Spring resolves `OrderService`'s `@Autowired` constructor and injects `OrderRepository`.
3. **Place Order & Close**
   * `App.java` calls `orderService.placeOrder()`, saves the order, and closes the container.

---

## Run the Project

Open `App.java`, right-click >> **Run As >> Java Application**.

### Output

```text
Processing Order
Saving order to database...
	Order ID: ORD-154
	Product Name: Sony Camera Lens F-15
Order Placed Successfully!
```

## Clone the Project Locally

1. Open a terminal and run:
   ```bash
   git clone https://github.com/hiaadityahere/spring-framework-projects.git
   cd spring-framework-projects/10-spring-core/10-spring-managed-beans/spring-managed-beans-using-annotation-based-configuration2
   ```
2. Open Eclipse and go to **File >> Import >> Maven >> Existing Maven Projects >> Next**.
3. Click **Browse**, select the `spring-managed-beans-using-annotation-based-configuration2` project folder, and click **Finish**.
4. Wait for Maven to download the dependencies, or right-click the project >> **Maven >> Update Project** (Alt+F5).
5. Open `App.java`, right-click >> **Run As >> Java Application**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
