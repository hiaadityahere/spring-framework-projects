# Field Dependency Injection using Plain Java

This plain Java project demonstrates **Field Dependency Injection** without Spring by assigning an `Address` object directly to a package-private `address` field on `Employee`.

## Tech Stack

* Java 17
* Eclipse IDE

## Prerequisites

* Java 17
* Eclipse IDE
* Git

## Concept

* **Field Injection**: Setting a dependency directly on a class field after the dependent object is constructed (`employee.address = address;`).
* **Visibility Constraint in Plain Java**: Because `Driver` and `Employee` are in the same package (`com.amazon.employee`), `Address address;` uses default (package-private) access so `Driver` can assign it directly (whereas Spring uses reflection to inject even `private` `@Autowired` fields).

---

## Step 1: Create the Java Project

Inside Eclipse:

1. Go to **File >> New >> Java Project**.
2. Set Project name to `field-di-using-java`.
3. Select Java 17 JRE and click **Finish**.

## Step 2: Create the Classes

| Class | Package | Purpose |
|---|---|---|
| `Address` | `com.amazon.employee` | Holds address fields and prints formatted address details. |
| `Employee` | `com.amazon.employee` | Holds employee fields and a package-private `Address address` field. |
| `Driver` | `com.amazon.employee` | Main class that constructs both objects, assigns `employee.address`, and prints details. |

* **`Address`**
  * Constructor initializes `line1`, `line2`, `landmark`, `city`, `state`, `pincode`, and `country`.
  * `displayAddressDetails()` prints each field with tab indentation.
* **`Employee`**
  * Constructor initializes `firstName`, `lastName`, and `employeeId`.
  * Declares `Address address;` with package-private access for direct field assignment.
* **`Driver`**
  * Creates `Address` and `Employee`, injects `employee.address = address`, and calls `employee.displayEmployeeDetails()`.

## Step 3: Assign the Field

In `Driver.java`, inject the `Address` instance directly using `employee.address = address;` before calling `displayEmployeeDetails()`.

---

## Project Structure

```text
field-di-using-java
├── src
│   └── com
│       └── amazon
│           └── employee
│               ├── Address.java
│               ├── Driver.java
│               └── Employee.java
└── README.md
```

## How It Works

1. **Create Dependency and Dependent Objects**
   * `Driver.main()` constructs `Address` and `Employee` separately.
2. **Inject via Field**
   * `employee.address = address;` assigns the `Address` reference directly to `Employee`'s field.
3. **Display Details**
   * `employee.displayEmployeeDetails()` prints employee info and `address.displayAddressDetails()`.

---

## Run the Project

Open `Driver.java`, right-click >> **Run As >> Java Application**.

### Output

```text
First Name: Alpha
Last Name: Beta
Employee ID: EMP-DEV-106
Address: 
	Line1: Flat 402, Prestige Shantiniketan
	Line2: Whitefield Main Road, Hoodi
	Landmark: Near Forum Shantiniketan Mall
	City: Bengaluru
	State: Karnataka
	Pincode: 560048
	Country: India
```

## Clone the Project Locally

1. Open a terminal and run:
   ```bash
   git clone https://github.com/hiaadityahere/spring-framework-projects.git
   cd spring-framework-projects/10-spring-core/20-dependency-injection/00-demonstrate-di-using-java/field-di-using-java
   ```
2. Open Eclipse and go to **File >> Import >> General >> Existing Projects into Workspace >> Next**.
3. Click **Browse**, select the `field-di-using-java` folder, and click **Finish**.
4. Open `Driver.java`, right-click >> **Run As >> Java Application**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
