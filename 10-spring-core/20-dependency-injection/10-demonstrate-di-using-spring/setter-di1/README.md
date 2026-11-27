# Setter Dependency Injection using Spring (Employee & Address)

This project demonstrates **Setter Dependency Injection** in Spring using **Java configuration** (`@Configuration` and `@Bean`), creating `Employee` first and calling `employee.setAddress(address())`.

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

* **Setter Injection in Spring**: The dependent bean (`Employee`) is constructed without its dependency (`Address`), and the dependency is injected afterward via a setter method (`setAddress(Address)`).
* **Java Config Setter Wiring**: In `SpringConfig`, `employee()` creates `new Employee("Alpha", "Beta", "E-123")` and calls `employee.setAddress(address())` to wire the Spring-managed `Address` bean.

---

## Step 1: Create the Maven Project

Standard Maven Setup with these values:

| Field | Value |
|---|---|
| Archetype | `maven-archetype-quickstart` 1.1 |
| Group Id | `com.flipkart` |
| Artifact Id | `setter-DI` |
| Version | `0.0.1-SNAPSHOT` |
| Package | `com.flipkart.setter_DI` |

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
| `Address` | `com.flipkart.beans` | Bean holding address fields and overriding `toString()`. |
| `Employee` | `com.flipkart.beans` | Bean exposing `setAddress(Address)` for setter injection. |
| `SpringConfig` | `com.flipkart.config` | `@Configuration` class defining `address()` and `employee()` beans. |
| `App` | `com.flipkart.setter_DI` | Main class that boots `AnnotationConfigApplicationContext` and prints `Employee`. |

* **`Address`**
  * Constructor initializes `line1`, `line2`, `landmark`, `city`, `pincode`, and `country`.
  * `toString()` formats all six fields with tab indentation.
* **`Employee`**
  * Constructor takes `(String firstName, String lastName, String empCode)`.
  * `setAddress(Address address)` injects the `Address` dependency.
  * `toString()` prints employee details and the injected `address`.
* **`SpringConfig`**
  * Defines `@Bean public Address address()` and `@Bean public Employee employee()`, wiring them with `employee.setAddress(address())`.
* **`App`**
  * Creates `AnnotationConfigApplicationContext(SpringConfig.class)`, fetches `Employee.class`, and prints it.

## Step 4: Wire via Setter in `SpringConfig.java`

Inside `@Bean public Employee employee()` in `SpringConfig.java`, construct `Employee` and invoke `employee.setAddress(address())` before returning the bean.

---

## Project Structure

```text
setter-di1
├── src
│   ├── main
│   │   └── java
│   │       └── com
│   │           └── flipkart
│   │               ├── beans
│   │               │   ├── Address.java
│   │               │   └── Employee.java
│   │               ├── config
│   │               │   └── SpringConfig.java
│   │               └── setter_DI
│   │                   └── App.java
│   └── test
│       └── java
│           └── com
│               └── flipkart
│                   └── setter_DI
│                       └── AppTest.java
├── pom.xml
└── README.md
```

## How It Works

1. **Initialize `AnnotationConfigApplicationContext`**
   * Loads `SpringConfig.class` and instantiates `address` and `employee`.
2. **Inject via Setter**
   * `employee.setAddress(address())` supplies the Spring-managed `Address` bean to `Employee`.
3. **Retrieve & Print**
   * `App.java` calls `context.getBean(Employee.class)` and prints `employee`.

---

## Run the Project

Open `App.java`, right-click >> **Run As >> Java Application**.

### Output

```text
Employee Details: 
	First Name - Alpha
	LastName - Beta
	Employee Code - E-123
	Address - 
		Line-1 -25th Main
		Line-2 - 16th Cross
		Landmark -Near Watertank
		City - Bengaluru
		Pincode - 5600XX
		Country - India
```

## Clone the Project Locally

1. Open a terminal and run:
   ```bash
   git clone https://github.com/hiaadityahere/spring-framework-projects.git
   cd spring-framework-projects/10-spring-core/20-dependency-injection/10-demonstrate-di-using-spring/setter-di1
   ```
2. Open Eclipse and go to **File >> Import >> Maven >> Existing Maven Projects >> Next**.
3. Click **Browse**, select the `setter-di1` project folder, and click **Finish**.
4. Wait for Maven to download the dependencies, or right-click the project >> **Maven >> Update Project** (Alt+F5).
5. Open `App.java`, right-click >> **Run As >> Java Application**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
