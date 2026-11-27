# Spring Beans using Java Config with BeanFactory

This project shows how to create and wire Spring beans using **Java configuration** (`@Configuration` and `@Bean`) with **`BeanFactory`** (`DefaultListableBeanFactory`) as the IoC Container.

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

* **`BeanFactory`** is the root interface of the Spring IoC Container responsible for basic bean management and dependency injection.
* **`DefaultListableBeanFactory`** is the core implementation of `BeanFactory`.
* **`BeanFactory` uses lazy loading**: beans are created only when requested via `getBean()`, not when definitions are registered.
* Unlike `ApplicationContext`, `BeanFactory` does not automatically process `@Configuration` and `@Bean` annotations. `AnnotatedBeanDefinitionReader` and `ConfigurationClassPostProcessor` are registered and invoked manually.

---

## Step 1: Create the Maven Project

Standard Maven Setup with these values:

| Field | Value |
|---|---|
| Archetype | `maven-archetype-quickstart` 1.1 |
| Group Id | `com.flipkart` |
| Artifact Id | `spring-beanfactory-java-config` |
| Version | `0.0.1-SNAPSHOT` |
| Package | `com.flipkart.spring_beanfactory_java_config` |

![New Maven Project wizard](./docs/images/01-new-maven-project-wizard.png)
![Workspace location](./docs/images/02-workspace-location.png)
![Select archetype](./docs/images/03-select-archetype-quickstart.png)
![Archetype parameters](./docs/images/04-archetype-parameters.png)
![Console confirm properties](./docs/images/05-console-confirm-properties.png)
![Project in Package Explorer](./docs/images/06-project-in-package-explorer.png)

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
| `OrderRepository` | `com.flipkart.spring_beanfactory_java_config.repository` | Data layer class that simulates saving an order. |
| `OrderService` | `com.flipkart.spring_beanfactory_java_config.service` | Business layer class that depends on `OrderRepository`. |
| `SpringConfig` | `com.flipkart.spring_beanfactory_java_config.config` | Java configuration class defining the Spring beans. |
| `App` | `com.flipkart.spring_beanfactory_java_config` | Main class that bootstraps `BeanFactory` and runs the flow. |

* **`OrderRepository`**
  * Defines `saveOrder()`, which prints `Order saved to database.`.
* **`OrderService`**
  * Holds an `OrderRepository` dependency injected via its constructor.
  * Defines `placeOrder()`, which prints `Placing order...` and delegates to `orderRepository.saveOrder()`.
* **`SpringConfig`**
  * Annotated with `@Configuration`.
  * Defines `@Bean` methods `orderRepository()` and `orderService()` (explicitly named `"orderService"`), wiring `orderRepository()` into `OrderService`.
* **`App`**
  * Creates `DefaultListableBeanFactory`, registers `SpringConfig`, processes `@Configuration`/`@Bean` definitions, retrieves `orderService`, and calls `placeOrder()`.

Full code is available in the [PDF](./docs/spring-beanfactory-java-config.pdf).

## Step 4: Configure and Bootstrap `BeanFactory`

Because `DefaultListableBeanFactory` only understands bean definitions, `App.java` manually attaches:
* `AnnotatedBeanDefinitionReader` to register `SpringConfig.class`.
* `ConfigurationClassPostProcessor` to parse `@Bean` methods (`postProcessBeanDefinitionRegistry`) and enhance `@Configuration` proxies (`postProcessBeanFactory`).

---

## Project Structure

```text
spring-beanfactory-java-config
├── docs
│   ├── images
│   │   ├── 01-new-maven-project-wizard.png
│   │   ├── 02-workspace-location.png
│   │   ├── 03-select-archetype-quickstart.png
│   │   ├── 04-archetype-parameters.png
│   │   ├── 05-console-confirm-properties.png
│   │   └── 06-project-in-package-explorer.png
│   └── spring-beanfactory-java-config.pdf
├── src
│   ├── main
│   │   └── java
│   │       └── com
│   │           └── flipkart
│   │               └── spring_beanfactory_java_config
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
│                   └── spring_beanfactory_java_config
│                       └── AppTest.java
├── pom.xml
└── README.md
```

## How It Works

1. **Create `DefaultListableBeanFactory`**
   * Initializes the basic IoC container.
2. **Register `SpringConfig` with `AnnotatedBeanDefinitionReader`**
   * Registers the `@Configuration` class as a bean definition.
3. **Run `ConfigurationClassPostProcessor`**
   * Scans `SpringConfig` for `@Bean` methods and registers `orderRepository` and `orderService` definitions inside `BeanFactory`.
4. **Retrieve `OrderService` and execute**
   * Calling `beanFactory.getBean("orderService", OrderService.class)` triggers lazy instantiation of `OrderRepository` and `OrderService`, then `placeOrder()` executes.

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
   cd spring-framework-projects/10-spring-core/00-ioc-container/00-bean-factory/spring-beanfactory-java-config
   ```
2. Open Eclipse and go to **File >> Import >> Maven >> Existing Maven Projects >> Next**.
3. Click **Browse**, select the `spring-beanfactory-java-config` project folder, and click **Finish**.
4. Wait for Maven to download the dependencies, or right-click the project >> **Maven >> Update Project** (Alt+F5).
5. Open `App.java`, right-click >> **Run As >> Java Application**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
