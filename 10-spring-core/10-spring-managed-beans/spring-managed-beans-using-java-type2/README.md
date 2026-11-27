# Spring Managed Beans using Java Configuration (Order Flow)

This project demonstrates how to define and wire layered Spring beans (`Order`, `OrderRepository`, and `OrderService`) using **Java configuration** (`@Configuration` and `@Bean`) with `AnnotationConfigApplicationContext`.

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

* **Java-Based Configuration (`@Configuration` & `@Bean`)**: Keeps dependency wiring explicit inside a central configuration class without modifying POJOs or using XML.
* **Bean Wiring via Method Calls**: Calling `order1()` and `orderRepository1()` inside `orderService1()` lets Spring inject the managed singleton beans into `OrderService`.

---

## Step 1: Create the Maven Project

Standard Maven Setup with these values:

| Field | Value |
|---|---|
| Archetype | `maven-archetype-quickstart` 1.1 |
| Group Id | `order` |
| Artifact Id | `spring-managed-beans-using-java-type2` |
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
| `OrderRepository` | `com.flipkart.repository` | Data layer class that saves and prints an `Order`. |
| `OrderService` | `com.flipkart.service` | Service class coordinating `Order` and `OrderRepository`. |
| `SpringConfig` | `com.flipkart.config` | `@Configuration` class defining `order1`, `orderRepository1`, and `orderService1`. |
| `App` | `com.flipkart` | Main class that boots the context, places the order, and closes the container. |

* **`Order`**
  * Constructor initializes `orderId` and `productName`; `displayOrder()` prints both fields.
* **`OrderRepository`**
  * Defines `saveOrder(Order order)` to print `Saving order to database...` and invoke `order.displayOrder()`.
* **`OrderService`**
  * Receives `Order` and `OrderRepository` via constructor injection and calls `orderRepository.saveOrder(order)` in `placeOrder()`.
* **`SpringConfig`**
  * Defines `@Bean("order1")`, `@Bean("orderRepository1")`, and `@Bean("orderService1")`.
* **`App`**
  * Starts `AnnotationConfigApplicationContext(SpringConfig.class)`, gets `"orderService1"`, calls `placeOrder()`, and closes the context.

## Step 4: Wire Beans in `SpringConfig.java`

In `SpringConfig.java`, create `@Bean` methods for `order1` (`"ORD-157"`, `"Sony Camera f-56"`) and `orderRepository1`, and pass both into `new OrderService(order1(), orderRepository1())`.

---

## Project Structure

```text
spring-managed-beans-using-java-type2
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

1. **Initialize `AnnotationConfigApplicationContext`**
   * Loads `SpringConfig.class` and registers `order1`, `orderRepository1`, and `orderService1`.
2. **Inject Dependencies**
   * `orderService1` receives the managed `order1` and `orderRepository1` beans via its constructor.
3. **Run & Close**
   * `App.java` calls `orderService.placeOrder()` and closes the `AnnotationConfigApplicationContext`.

---

## Run the Project

Open `App.java`, right-click >> **Run As >> Java Application**.

### Output

```text
Processing Order...
Saving order to database...
	Order ID: ORD-157
	Product Name: Sony Camera f-56
```

## Clone the Project Locally

1. Open a terminal and run:
   ```bash
   git clone https://github.com/hiaadityahere/spring-framework-projects.git
   cd spring-framework-projects/10-spring-core/10-spring-managed-beans/spring-managed-beans-using-java-type2
   ```
2. Open Eclipse and go to **File >> Import >> Maven >> Existing Maven Projects >> Next**.
3. Click **Browse**, select the `spring-managed-beans-using-java-type2` project folder, and click **Finish**.
4. Wait for Maven to download the dependencies, or right-click the project >> **Maven >> Update Project** (Alt+F5).
5. Open `App.java`, right-click >> **Run As >> Java Application**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
