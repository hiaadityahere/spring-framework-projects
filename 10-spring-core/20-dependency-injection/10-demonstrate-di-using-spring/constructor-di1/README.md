# Constructor Dependency Injection using Spring (Employee & Address)

This project demonstrates **Constructor Dependency Injection** in Spring using **Java configuration** (`@Configuration` and `@Bean`), wiring an `Address` bean into an `Employee` bean.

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

* **Constructor Injection in Spring**: The dependency (`Address`) is passed through the `Employee` constructor when the bean is created in `SpringConfig`.
* **Java Config Wiring**: Inside `SpringConfig`, `@Bean public Employee employee()` calls `address()` and passes the Spring-managed `Address` bean into `new Employee(...)`.

---

## Step 1: Create the Maven Project

Standard Maven Setup with these values:

| Field | Value |
|---|---|
| Archetype | `maven-archetype-quickstart` 1.1 |
| Group Id | `com.flipkart` |
| Artifact Id | `constructor-DI` |
| Version | `0.0.1-SNAPSHOT` |
| Package | `com.flipkart.constructor_DI` |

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
| `Address` | `com.flipkart.beans` | Bean class holding address fields and overriding `toString()`. |
| `Employee` | `com.flipkart.beans` | Bean class receiving `Address` via constructor injection and overriding `toString()`. |
| `SpringConfig` | `com.flipkart.config` | `@Configuration` class defining `address()` and `employee()` beans. |
| `App` | `com.flipkart.constructor_DI` | Main class that boots `AnnotationConfigApplicationContext` and prints `Employee`. |

* **`Address`**
  * Constructor initializes `line1`, `line2`, `landmark`, `city`, `pincode`, and `country`.
  * `toString()` formats all six fields with tab indentation.
* **`Employee`**
  * Constructor takes `(String firstName, String lastName, String empCode, Address address)`.
  * `toString()` prints employee fields and embeds `address`.
* **`SpringConfig`**
  * Defines `@Bean public Address address()` and `@Bean public Employee employee()`, passing `address()` into `Employee`'s constructor.
* **`App`**
  * Creates `AnnotationConfigApplicationContext(SpringConfig.class)`, retrieves `Employee.class`, and prints it.

## Step 4: Wire Beans in `SpringConfig.java`

In `SpringConfig.java`, pass `address()` into `new Employee("Alpha", "Beta", "E-123", address())` inside the `employee()` `@Bean` method.

---

## Project Structure

```text
constructor-di1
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
│   │               └── constructor_DI
│   │                   └── App.java
│   └── test
│       └── java
│           └── com
│               └── flipkart
│                   └── constructor_DI
│                       └── AppTest.java
├── pom.xml
└── README.md
```

## How It Works

1. **Initialize `AnnotationConfigApplicationContext`**
   * Loads `SpringConfig.class` and creates the `address` bean.
2. **Inject via Constructor**
   * Spring creates the `employee` bean by passing the `address` bean into `Employee`'s constructor.
3. **Retrieve & Print**
   * `App.java` calls `context.getBean(Employee.class)` and prints `employee` (invoking `Employee.toString()` and `Address.toString()`).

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
   cd spring-framework-projects/10-spring-core/20-dependency-injection/10-demonstrate-di-using-spring/constructor-di1
   ```
2. Open Eclipse and go to **File >> Import >> Maven >> Existing Maven Projects >> Next**.
3. Click **Browse**, select the `constructor-di1` project folder, and click **Finish**.
4. Wait for Maven to download the dependencies, or right-click the project >> **Maven >> Update Project** (Alt+F5).
5. Open `App.java`, right-click >> **Run As >> Java Application**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
