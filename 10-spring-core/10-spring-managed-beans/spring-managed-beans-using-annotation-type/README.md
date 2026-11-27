# Spring Managed Beans using Annotation Configuration

This project shows how to create a Spring-managed bean using **annotation-based configuration** (`@Component`, `@ComponentScan`, and `@Value`) instead of XML or `@Bean` methods.

## Tech Stack

* Java 17
* Maven
* Spring Context 6.2.19
* Eclipse IDE

## Prerequisites

* Java 17
* Maven
* Eclipse IDE
* Git

## Concept

* **`@Component`**: Stereotype annotation marking a class (`Employee`) to be automatically registered as a bean in the Spring container.
* **`@ComponentScan`**: Configures the package (`com.amazon`) where Spring searches for `@Component` classes.
* **`@Value`**: Injects literal values (`123`, `"Alpha"`, `"PREMIUM"`) directly into fields or constructor parameters.
* **Constructor Injection vs Field Injection**: `Employee.java` demonstrates constructor injection with `@Value` (and keeps a commented-out field injection version for comparison).

---

## Step 1: Create the Maven Project

Standard Maven Setup with these values:

| Field | Value |
|---|---|
| Archetype | `maven-archetype-quickstart` 1.1 |
| Group Id | `com.amazon.user` |
| Artifact Id | `spring-managed-beans-using-annotation-type` |
| Version | `0.0.1-SNAPSHOT` |
| Package | `com.amazon.user` |

## Step 2: Add Dependencies

Add the dependency inside `<dependencies>` in `pom.xml`.

```xml
<dependency>
    <groupId>org.springframework</groupId>
    <artifactId>spring-context</artifactId>
    <version>6.2.19</version>
</dependency>
```

## Step 3: Create the Classes

| Class | Package | Purpose |
|---|---|---|
| `Employee` | `com.amazon.employee` | `@Component` bean holding `id`, `name`, and `band` injected via `@Value`. |
| `SpringConfig` | `com.amazon.config` | Configuration class enabling `@ComponentScan(basePackages = "com.amazon")`. |
| `App` | `com.amazon.user` | Main class that initializes `AnnotationConfigApplicationContext` and runs the bean. |

* **`Employee`**
  * Annotated with `@Component`.
  * Constructor injects `@Value("123") int id`, `@Value("Alpha") String name`, and `@Value("PREMIUM") String band` (with commented-out field injection code for testing both approaches).
  * `displayInfo()` prints `id`, `name`, and `band`.
* **`SpringConfig`**
  * Annotated with `@Configuration` and `@ComponentScan(basePackages = "com.amazon")`.
* **`App`**
  * Starts `AnnotationConfigApplicationContext(SpringConfig.class)`, retrieves `Employee.class`, and calls `employee.displayInfo()`.

Full code is available in the [PDF](./docs/spring-managed-beans-using-annotation-type.pdf).

## Step 4: Scan Components and Inject Values

In `SpringConfig.java`, point `@ComponentScan` to `"com.amazon"` so Spring picks up `Employee`, resolves the `@Value` annotations on its constructor, and instantiates the bean.

---

## Project Structure

```text
spring-managed-beans-using-annotation-type
├── docs
│   └── spring-managed-beans-using-annotation-type.pdf
├── src
│   ├── main
│   │   └── java
│   │       └── com
│   │           └── amazon
│   │               ├── config
│   │               │   └── SpringConfig.java
│   │               ├── employee
│   │               │   └── Employee.java
│   │               └── user
│   │                   └── App.java
│   └── test
│       └── java
│           └── com
│               └── amazon
│                   └── user
│                       └── AppTest.java
├── pom.xml
└── README.md
```

## How It Works

1. **Initialize `AnnotationConfigApplicationContext`**
   * Reads `SpringConfig` and scans the `com.amazon` package.
2. **Discover and Instantiate `Employee`**
   * Finds `@Component` on `Employee` and injects the `@Value` literals into its constructor.
3. **Display Bean Details**
   * `App.java` calls `context.getBean(Employee.class)` and invokes `displayInfo()`.

---

## Run the Project

Open `App.java`, right-click >> **Run As >> Java Application**.

### Output

```text
Creating Spring beans using Annotation Type
id=123, name=Alpha, band=PREMIUM
```

## Clone the Project Locally

1. Open a terminal and run:
   ```bash
   git clone https://github.com/hiaadityahere/spring-framework-projects.git
   cd spring-framework-projects/10-spring-core/10-spring-managed-beans/spring-managed-beans-using-annotation-type
   ```
2. Open Eclipse and go to **File >> Import >> Maven >> Existing Maven Projects >> Next**.
3. Click **Browse**, select the `spring-managed-beans-using-annotation-type` project folder, and click **Finish**.
4. Wait for Maven to download the dependencies, or right-click the project >> **Maven >> Update Project** (Alt+F5).
5. Open `App.java`, right-click >> **Run As >> Java Application**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
