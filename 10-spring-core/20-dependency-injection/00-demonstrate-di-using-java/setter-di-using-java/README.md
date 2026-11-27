# Setter Dependency Injection using Plain Java

This plain Java project demonstrates **Setter Dependency Injection** without Spring by creating an `Employee` object first and injecting its `Address` dependency via `setAddress(Address)`.

## Tech Stack

* Java 17
* Eclipse IDE

## Prerequisites

* Java 17
* Eclipse IDE
* Git

## Concept

* **Setter Injection**: Providing a dependency through a public setter method (`setAddress(Address)`) after the object has been constructed.
* **Encapsulation**: Keeps `address` `private` inside `Employee` while still allowing external wiring from `Driver`.

---

## Step 1: Create the Java Project

Inside Eclipse:

1. Go to **File >> New >> Java Project**.
2. Set Project name to `setter-di-using-java`.
3. Select Java 17 JRE and click **Finish**.

## Step 2: Create the Classes

| Class | Package | Purpose |
|---|---|---|
| `Address` | `com.amazon.employee` | Holds address fields and prints formatted address details. |
| `Employee` | `com.amazon.employee` | Holds employee fields and exposes `setAddress(Address)` for setter injection. |
| `Driver` | `com.amazon.employee` | Main class that constructs both objects, calls `setAddress()`, and prints details. |

* **`Address`**
  * Constructor initializes `line1`, `line2`, `landmark`, `city`, `state`, `pincode`, and `country`.
  * `displayAddressDetails()` prints each field with tab indentation.
* **`Employee`**
  * Constructor initializes `firstName`, `lastName`, and `employeeId`.
  * `setAddress(Address address)` sets the `private Address address` field.
* **`Driver`**
  * Instantiates `Address` and `Employee`, invokes `employee.setAddress(address)`, and calls `employee.displayEmployeeDetails()`.

## Step 3: Wire via Setter

In `Driver.java`, inject the `Address` object after constructing `Employee` by calling `employee.setAddress(address)`.

---

## Project Structure

```text
setter-di-using-java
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
2. **Inject via Setter**
   * `employee.setAddress(address)` populates `Employee`'s private `address` field.
3. **Display Details**
   * `employee.displayEmployeeDetails()` prints employee details followed by `address.displayAddressDetails()`.

---

## Run the Project

Open `Driver.java`, right-click >> **Run As >> Java Application**.

### Output

```text
===== Employee Details =====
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
   cd spring-framework-projects/10-spring-core/20-dependency-injection/00-demonstrate-di-using-java/setter-di-using-java
   ```
2. Open Eclipse and go to **File >> Import >> General >> Existing Projects into Workspace >> Next**.
3. Click **Browse**, select the `setter-di-using-java` folder, and click **Finish**.
4. Open `Driver.java`, right-click >> **Run As >> Java Application**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
