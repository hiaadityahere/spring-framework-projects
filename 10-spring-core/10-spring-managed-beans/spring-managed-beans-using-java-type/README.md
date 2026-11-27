# Spring Managed Beans using Java Configuration

This project demonstrates how to create and retrieve multiple `Employee` beans using **Java configuration** (`@Configuration` and `@Bean`) with both explicit bean names and default method-name bean IDs.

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

* **`@Configuration`**: Marks a Java class as a source of Spring bean definitions.
* **`@Bean`**: Indicates that a method produces a bean to be managed by the Spring container.
* **Bean Naming**:
  * `@Bean("emp1")` assigns an explicit bean ID (`"emp1"`).
  * `@Bean` without a name uses the method name (`"createEmp3"`) as the default bean ID.

---

## Step 1: Create the Maven Project

Standard Maven Setup with these values:

| Field | Value |
|---|---|
| Archetype | `maven-archetype-quickstart` 1.1 |
| Group Id | `com.amazon.user` |
| Artifact Id | `spring-managed-beans-using-java-type` |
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
| `Employee` | `com.amazon.employee` | POJO holding `name`, `id`, and `band` with `displayInfo()`. |
| `SpringConfig` | `com.amazon.config` | `@Configuration` class defining three `Employee` beans. |
| `App` | `com.amazon.user` | Main class that loads `SpringConfig` and retrieves all three beans. |

* **`Employee`**
  * Constructor accepts `name`, `id`, and `band`; `displayInfo()` prints them.
* **`SpringConfig`**
  * Defines `@Bean("emp1")`, `@Bean("emp2")`, and `@Bean` (`createEmp3()`) returning three `Employee` instances.
* **`App`**
  * Creates `AnnotationConfigApplicationContext(SpringConfig.class)` and retrieves `"emp1"`, `"emp2"`, and `"createEmp3"`.

Full code is available in the [PDF](./docs/spring-managed-beans-using-java-type.pdf).

## Step 4: Register and Retrieve Beans

In `SpringConfig.java`, define the three `@Bean` methods, and in `App.java`, fetch each bean by its ID (`"emp1"`, `"emp2"`, and `"createEmp3"`) and call `displayInfo()`.

---

## Project Structure

```text
spring-managed-beans-using-java-type
├── docs
│   └── spring-managed-beans-using-java-type.pdf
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

1. **Load `SpringConfig`**
   * `AnnotationConfigApplicationContext(SpringConfig.class)` registers `emp1`, `emp2`, and `createEmp3`.
2. **Retrieve Beans by Name**
   * `context.getBean("emp1", Employee.class)` and `context.getBean("emp2", Employee.class)` use explicit `@Bean` names, while `context.getBean("createEmp3", Employee.class)` uses the method name.
3. **Display Employee Details**
   * Calls `displayInfo()` on all three beans.

---

## Run the Project

Open `App.java`, right-click >> **Run As >> Java Application**.

### Output

```text
Creating Spring Beans using Java...
name=Alpha, id=EMP-101, band=PREMIUM
name=Beta, id=EMP-102, band=SEMI-PREMIUM
name=Charlie, id=EMP-103, band=REGULAR
```

## Clone the Project Locally

1. Open a terminal and run:
   ```bash
   git clone https://github.com/hiaadityahere/spring-framework-projects.git
   cd spring-framework-projects/10-spring-core/10-spring-managed-beans/spring-managed-beans-using-java-type
   ```
2. Open Eclipse and go to **File >> Import >> Maven >> Existing Maven Projects >> Next**.
3. Click **Browse**, select the `spring-managed-beans-using-java-type` project folder, and click **Finish**.
4. Wait for Maven to download the dependencies, or right-click the project >> **Maven >> Update Project** (Alt+F5).
5. Open `App.java`, right-click >> **Run As >> Java Application**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
