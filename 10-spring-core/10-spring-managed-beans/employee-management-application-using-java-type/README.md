# Employee Management Application using Java Configuration

This project demonstrates how to configure multiple Spring beans of the same type (`Department`, `Address`, and `Employee`) using **Java configuration** (`@Configuration`, `@Bean`) and disambiguate nested dependencies using **`@Qualifier`**.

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

* **Nested Object Beans**: `Employee` has `Department` and `Address` objects (HAS-A relationship) managed by Spring.
* **Multiple Beans of the Same Type**: When two `Department` beans (`developerDepartment`, `qaDepartment`) and two `Address` beans (`bengaluruAddress`, `hyderabadAddress`) exist in the container, injecting by type alone causes ambiguity.
* **`@Qualifier` on `@Bean` Parameters**: Adding `@Qualifier("beanName")` on `@Bean` method parameters tells Spring exactly which bean instance to pass into each `Employee`.

---

## Step 1: Create the Maven Project

Standard Maven Setup with these values:

| Field | Value |
|---|---|
| Archetype | `maven-archetype-quickstart` 1.1 |
| Group Id | `com.amazon.user` |
| Artifact Id | `employee-management-application-using-java-type` |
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
| `Address` | `com.amazon.employee` | POJO holding `city`, `state`, and `country`. |
| `Department` | `com.amazon.employee` | POJO holding `departmentId` and `departmentName`. |
| `Employee` | `com.amazon.employee` | POJO holding `name`, `id`, `band`, `Department`, and `Address`. |
| `SpringConfig` | `com.amazon.config` | Java configuration class defining two sets of beans (`emp1` and `emp2`). |
| `App` | `com.amazon.user` | Main class that starts `AnnotationConfigApplicationContext` and prints both employees. |

* **`Address`**
  * Uses a constructor for `city`, `state`, and `country` and overrides `toString()` for indented output.
* **`Department`**
  * Uses a constructor for `departmentId` and `departmentName` and returns `departmentName` in `toString()`.
* **`Employee`**
  * Receives `name`, `id`, `band`, `Department`, and `Address` via its constructor and exposes `displayInfo()`.
* **`SpringConfig`**
  * Defines `developerDepartment`, `bengaluruAddress`, `qaDepartment`, and `hyderabadAddress` beans.
  * Defines `emp1` and `emp2` `@Bean` methods using `@Qualifier` parameters so each employee receives its matching `Department` and `Address`.
* **`App`**
  * Loads `SpringConfig.class` via `AnnotationConfigApplicationContext`, retrieves `emp1` and `emp2`, and calls `displayInfo()`.

Full code is available in the [PDF](./docs/employee-management-application-using-java-type.pdf).

## Step 4: Wire Beans with `@Qualifier`

In `SpringConfig.java`, pass `@Qualifier("developerDepartment")` and `@Qualifier("bengaluruAddress")` into `createEmployee1(...)`, and `@Qualifier("qaDepartment")` and `@Qualifier("hyderabadAddress")` into `createEmployee2(...)`.

---

## Project Structure

```text
employee-management-application-using-java-type
├── docs
│   └── employee-management-application-using-java-type.pdf
├── src
│   ├── main
│   │   └── java
│   │       └── com
│   │           └── amazon
│   │               ├── config
│   │               │   └── SpringConfig.java
│   │               ├── employee
│   │               │   ├── Address.java
│   │               │   ├── Department.java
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

1. **Create `AnnotationConfigApplicationContext`**
   * Spring scans `SpringConfig` and instantiates both `Department` beans and both `Address` beans.
2. **Resolve `@Qualifier` Dependencies**
   * Spring matches each `@Qualifier` bean name and constructs `emp1` (Developer, Bengaluru) and `emp2` (QA, Hyderabad).
3. **Retrieve and Display Employees**
   * `App.java` fetches `"emp1"` and `"emp2"` by bean ID and prints their full details.

---

## Run the Project

Open `App.java`, right-click >> **Run As >> Java Application**.

### Output

```text
Creating Spring Beans using Java...
=============================================
Employee Details: 
	Name: Alpha
	ID: EMP-101
	Band: PREMIUM
	Department: Developer
	Address: 
		City:Bengaluru
		State:Karnataka
		Country:India
=============================================
Employee Details: 
	Name: Beta
	ID: EMP-102
	Band: REGULAR
	Department: QA
	Address: 
		City:Hyderabad
		State:Telangana
		Country:India
```

## Clone the Project Locally

1. Open a terminal and run:
   ```bash
   git clone https://github.com/hiaadityahere/spring-framework-projects.git
   cd spring-framework-projects/10-spring-core/10-spring-managed-beans/employee-management-application-using-java-type
   ```
2. Open Eclipse and go to **File >> Import >> Maven >> Existing Maven Projects >> Next**.
3. Click **Browse**, select the `employee-management-application-using-java-type` project folder, and click **Finish**.
4. Wait for Maven to download the dependencies, or right-click the project >> **Maven >> Update Project** (Alt+F5).
5. Open `App.java`, right-click >> **Run As >> Java Application**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
