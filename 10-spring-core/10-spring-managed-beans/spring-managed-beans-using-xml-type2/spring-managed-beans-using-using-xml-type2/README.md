# Spring Managed Beans using XML Configuration (Order Flow)

This project demonstrates how to wire layered beans (`Order`, `OrderRepository`, and `OrderService`) using **XML configuration** (`beans.xml`) with constructor injection (`index` and `ref`).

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

* **XML Bean Wiring with `ref`**: Dependencies between service, repository, and model beans are wired externally in `beans.xml` using `<constructor-arg index="..." ref="..." />`.
* **Indexed Constructor Arguments**: Specifying `index="0"` and `index="1"` explicitly maps XML arguments to the Java constructor parameter positions.

---

## Step 1: Create the Maven Project

Standard Maven Setup with these values:

| Field | Value |
|---|---|
| Archetype | `maven-archetype-quickstart` 1.1 |
| Group Id | `finance` |
| Artifact Id | `spring-managed-beans-using-using-xml-type2` |
| Version | `0.0.1-SNAPSHOT` |
| Package | `com.flipkart.finance` |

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
| `Order` | `com.flipkart.finance.model` | Model class holding `orderId` (`int`) and `productName` (`String`). |
| `OrderRepository` | `com.flipkart.finance.repository` | Data layer class that saves and prints an `Order`. |
| `OrderService` | `com.flipkart.finance.service` | Service class coordinating `Order` and `OrderRepository`. |
| `App` | `com.flipkart.finance` | Main class that loads `beans.xml` and calls `placeOrder()`. |

* **`Order`**
  * Constructor accepts `int orderId` and `String productName`; `displayOrder()` prints both.
* **`OrderRepository`**
  * Defines `save(Order order)` to print `Saving order to DB...` and call `order.displayOrder()`.
* **`OrderService`**
  * Receives `Order` and `OrderRepository` through its constructor; `placeOrder()` prints `Processing order...`, delegates to `orderRepository.save(order)`, and prints `Order placed successfully!`.
* **`App`**
  * Loads `beans.xml` via `ClassPathXmlApplicationContext`, retrieves `"orderService1"`, and calls `placeOrder()`.

## Step 4: Configure Beans in `beans.xml`

In `src/main/resources/beans.xml`, define:
* `order1` (`com.flipkart.finance.model.Order`) with `index="0" value="111"` and `index="1" value="123"`.
* `orderRepository1` (`com.flipkart.finance.repository.OrderRepository`).
* `orderService1` (`com.flipkart.finance.service.OrderService`) referencing `order1` at `index="0"` and `orderRepository1` at `index="1"`.

---

## Project Structure

```text
spring-managed-beans-using-using-xml-type2
├── src
│   ├── main
│   │   ├── java
│   │   │   └── com
│   │   │       └── flipkart
│   │   │           └── finance
│   │   │               ├── model
│   │   │               │   └── Order.java
│   │   │               ├── repository
│   │   │               │   └── OrderRepository.java
│   │   │               ├── service
│   │   │               │   └── OrderService.java
│   │   │               └── App.java
│   │   └── resources
│   │       └── beans.xml
│   └── test
│       └── java
│           └── com
│               └── flipkart
│                   └── finance
│                       └── AppTest.java
├── pom.xml
└── README.md
```

## How It Works

1. **Load `beans.xml`**
   * `ClassPathXmlApplicationContext("beans.xml")` reads the bean definitions and creates `order1` and `orderRepository1`.
2. **Construct `OrderService`**
   * Spring injects `order1` and `orderRepository1` into `orderService1` via constructor injection.
3. **Place Order**
   * `App.java` calls `orderService1.placeOrder()`, which logs processing, saves/prints the order, and confirms placement.

---

## Run the Project

Open `App.java`, right-click >> **Run As >> Java Application**.

### Output

```text
Processing order...
Saving order to DB...
Order ID: 111
Product: 123
Order placed successfully!
```

## Clone the Project Locally

1. Open a terminal and run:
   ```bash
   git clone https://github.com/hiaadityahere/spring-framework-projects.git
   cd spring-framework-projects/10-spring-core/10-spring-managed-beans/spring-managed-beans-using-xml-type2/spring-managed-beans-using-using-xml-type2
   ```
2. Open Eclipse and go to **File >> Import >> Maven >> Existing Maven Projects >> Next**.
3. Click **Browse**, select the `spring-managed-beans-using-using-xml-type2` project folder, and click **Finish**.
4. Wait for Maven to download the dependencies, or right-click the project >> **Maven >> Update Project** (Alt+F5).
5. Open `App.java`, right-click >> **Run As >> Java Application**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
