# Employee Management Application using XML Configuration (Nested Beans)

This project demonstrates how Spring creates and injects **nested custom object beans** (`Address` and `Department`) into an `Employee` bean using **XML configuration** (`beans.xml`) and `<constructor-arg>` with `value` and `ref`.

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

* **Nested Object / Non-Primitive Dependency**: When a bean (`Employee`) holds references to other custom classes (`Address`, `Department`).
* **`value` vs `ref` in `<constructor-arg>`**:
  * `value`: Passes literal values (`101`, `"Alpha"`, `"BLR"`).
  * `ref`: Injects another Spring-managed bean by its `id` (`ref="address"`, `ref="department"`).
* **Dependency Resolution**: Spring resolves the dependency graph and instantiates `address` and `department` before constructing `employee`.

---

## Step 1: Create the Maven Project

Standard Maven Setup with these values:

| Field | Value |
|---|---|
| Archetype | `maven-archetype-quickstart` 1.1 |
| Group Id | `com.amazon.user` |
| Artifact Id | `employee-management-application-using-xml-type` |
| Version | `0.0.1-SNAPSHOT` |
| Package | `com.amazon.employee` |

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
| `Employee` | `com.amazon.employee` | POJO holding `id`, `name`, `Address`, and `Department`. |
| `App` | `com.amazon.employee` | Main class that loads `beans.xml` and prints employee details. |

* **`Address`**
  * Provides an all-arguments constructor and overrides `toString()` to format address lines.
* **`Department`**
  * Provides an all-arguments constructor and overrides `toString()` to return `departmentName`.
* **`Employee`**
  * Accepts `(int id, String name, Address address, Department department)` in its constructor and defines `displayEmployeeInfo()`.
* **`App`**
  * Loads `beans.xml` with `ClassPathXmlApplicationContext`, fetches `"employee"`, and calls `displayEmployeeInfo()`.

Full code is available in the [PDF](./docs/spring-manages-nested-beans-xml-type.pdf).

## Step 4: Configure Beans in `beans.xml`

Create `src/main/resources/beans.xml` and define:
* `address` bean (`id="address"`) with `city`, `state`, and `country` constructor arguments.
* `department` bean (`id="department"`) with `departmentId` and `departmentName` constructor arguments.
* `employee` bean (`id="employee"`) mixing `value` (`101`, `"Alpha"`) and `ref` (`"address"`, `"department"`).

---

## Project Structure

```text
employee-management-application-using-xml-type
├── docs
│   └── spring-manages-nested-beans-xml-type.pdf
├── src
│   ├── main
│   │   ├── java
│   │   │   └── com
│   │   │       └── amazon
│   │   │           └── employee
│   │   │               ├── Address.java
│   │   │               ├── App.java
│   │   │               ├── Department.java
│   │   │               └── Employee.java
│   │   └── resources
│   │       └── beans.xml
│   └── test
│       └── java
│           └── com
│               └── amazon
│                   └── employee
│                       └── AppTest.java
├── pom.xml
└── README.md
```

## How It Works

1. **Load `beans.xml`**
   * `ClassPathXmlApplicationContext("beans.xml")` parses the three bean definitions.
2. **Instantiate Nested Beans First**
   * Spring constructs `address` and `department` before creating `employee`.
3. **Inject and Execute**
   * Spring passes `101`, `"Alpha"`, `address`, and `department` into `Employee`'s constructor, and `App.java` calls `employee1.displayEmployeeInfo()`.

---

## Run the Project

Open `App.java`, right-click >> **Run As >> Java Application**.

### Output

```text
Employee Details: 
Name: Alpha
Address: 
	city = BLR
	state = Karnataka
	country=India
Department: engineering
```

## Clone the Project Locally

1. Open a terminal and run:
   ```bash
   git clone https://github.com/hiaadityahere/spring-framework-projects.git
   cd spring-framework-projects/10-spring-core/10-spring-managed-beans/employee-management-application-using-xml-type
   ```
2. Open Eclipse and go to **File >> Import >> Maven >> Existing Maven Projects >> Next**.
3. Click **Browse**, select the `employee-management-application-using-xml-type` project folder, and click **Finish**.
4. Wait for Maven to download the dependencies, or right-click the project >> **Maven >> Update Project** (Alt+F5).
5. Open `App.java`, right-click >> **Run As >> Java Application**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
