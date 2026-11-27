# Spring Beans using Java Config with ApplicationContext

This project shows how to create and wire Spring beans using **Java configuration** (`@Configuration` and `@Bean`) with **`ApplicationContext`** (`AnnotationConfigApplicationContext`) as the IoC Container.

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

* **`ApplicationContext`** is a sub-interface of `BeanFactory` that adds enterprise features (event publishing, internationalization, resource loading) and automatically processes `@Configuration` and `@Bean` annotations.
* **`AnnotationConfigApplicationContext`** is the `ApplicationContext` implementation for Java-based and annotation-based configurations.
* **`ApplicationContext` uses eager loading**: singleton beans are instantiated as soon as the container starts, so `getBean()` returns an already-created instance.
* Unlike `BeanFactory`, no manual `AnnotatedBeanDefinitionReader` or `ConfigurationClassPostProcessor` setup is required.

---

## Step 1: Create the Maven Project

Standard Maven Setup with these values:

| Field | Value |
|---|---|
| Archetype | `maven-archetype-quickstart` 1.1 |
| Group Id | `com.flipkart` |
| Artifact Id | `spring-applicationcontext-java-config` |
| Version | `0.0.1-SNAPSHOT` |
| Package | `com.flipkart.spring_applicationcontext_java_config` |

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
| `OrderRepository` | `com.flipkart.spring_applicationcontext_java_config.repository` | Data layer class that simulates saving an order. |
| `OrderService` | `com.flipkart.spring_applicationcontext_java_config.service` | Business layer class that depends on `OrderRepository`. |
| `SpringConfig` | `com.flipkart.spring_applicationcontext_java_config.config` | Java configuration class defining the Spring beans. |
| `App` | `com.flipkart.spring_applicationcontext_java_config` | Main class that starts `AnnotationConfigApplicationContext` and runs the flow. |

* **`OrderRepository`**
  * Defines `saveOrder()`, which prints `Order saved to database.`.
* **`OrderService`**
  * Receives `OrderRepository` via constructor dependency injection.
  * Defines `placeOrder()`, which prints `Placing order...` and calls `orderRepository.saveOrder()`.
* **`SpringConfig`**
  * Annotated with `@Configuration`.
  * Defines `@Bean` methods `orderRepository()` and `orderService()` (bean name `"orderService"`), injecting `orderRepository()` into `OrderService`.
* **`App`**
  * Creates `new AnnotationConfigApplicationContext(SpringConfig.class)`, retrieves `orderService`, calls `placeOrder()`, and closes the context.

Full code is available in the [PDF](./docs/spring-applicationcontext-java-config.pdf).

## Step 4: Bootstrap `ApplicationContext`

In `App.java`, pass `SpringConfig.class` directly to `AnnotationConfigApplicationContext`, retrieve the `"orderService"` bean, call `placeOrder()`, and call `context.close()` to release container resources.

---

## Project Structure

```text
spring-applicationcontext-java-config
├── docs
│   └── spring-applicationcontext-java-config.pdf
├── src
│   ├── main
│   │   └── java
│   │       └── com
│   │           └── flipkart
│   │               └── spring_applicationcontext_java_config
│   │                   ├── config
│   │                   │   └── SpringConfig.java
│   │                   ├── repository
│   │                   │   └── OrderRepository.java
│   │                   ├── service
│   │                   │   └── OrderService.java
│   │                   └── App.java
│   └── test
│       └── java
│           └── com
│               └── flipkart
│                   └── spring_applicationcontext_java_config
│                       └── AppTest.java
├── pom.xml
└── README.md
```

## How It Works

1. **Initialize `AnnotationConfigApplicationContext`**
   * Loads `SpringConfig.class`, processes `@Configuration` and `@Bean` methods automatically, and eagerly creates `orderRepository` and `orderService` singletons.
2. **Retrieve `OrderService` bean**
   * `context.getBean("orderService", OrderService.class)` returns the pre-wired `OrderService` instance.
3. **Execute business method & close context**
   * Calls `orderService.placeOrder()` and closes the container with `context.close()`.

---

## Run the Project

Open `App.java`, right-click >> **Run As >> Java Application**.

### Output

```text
Placing order...
Order saved to database.
```

## Clone the Project Locally

1. Open a terminal and run:
   ```bash
   git clone https://github.com/hiaadityahere/spring-framework-projects.git
   cd spring-framework-projects/10-spring-core/00-ioc-container/10-application-context/spring-applicationcontext-java-config/spring-applicationcontext-java-config
   ```
2. Open Eclipse and go to **File >> Import >> Maven >> Existing Maven Projects >> Next**.
3. Click **Browse**, select the `spring-applicationcontext-java-config` project folder, and click **Finish**.
4. Wait for Maven to download the dependencies, or right-click the project >> **Maven >> Update Project** (Alt+F5).
5. Open `App.java`, right-click >> **Run As >> Java Application**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
