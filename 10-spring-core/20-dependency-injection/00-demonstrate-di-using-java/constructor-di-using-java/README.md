# Constructor Dependency Injection using Plain Java

This plain Java project demonstrates **Constructor Dependency Injection** without Spring by manually creating an `Address` object and passing it into an `Employee` via its constructor.

## Tech Stack

* Java 17
* Eclipse IDE

## Prerequisites

* Java 17
* Eclipse IDE
* Git

## Concept

* **Dependency Injection (DI)**: Passing required dependent objects (`Address`) from outside rather than creating them inside the dependent class (`Employee`).
* **Constructor Injection**: Supplying dependencies through the class constructor at object creation time, ensuring the object starts in a valid, fully initialized state.

---

## Step 1: Create the Java Project

Inside Eclipse:

1. Go to **File >> New >> Java Project**.
2. Set Project name to `constructor-di-using-java`.
3. Select Java 17 JRE and click **Finish**.

## Step 2: Create the Classes

| Class | Package | Purpose |
|---|---|---|
| `Address` | `com.amazon.employee` | Holds address fields and prints formatted address details. |
| `Employee` | `com.amazon.employee` | Holds employee fields and receives `Address` via constructor injection. |
| `Driver` | `com.amazon.employee` | Main class that creates `Address`, injects it into `Employee`, and prints details. |

* **`Address`**
  * Constructor initializes `line1`, `line2`, `landmark`, `city`, `state`, `pincode`, and `country`.
  * `displayAddressDetails()` prints each field with tab indentation.
* **`Employee`**
  * Constructor takes `(String firstName, String lastName, String employeeId, Address address)`.
  * `displayEmployeeDetails()` prints employee details and delegates address printing to `address.displayAddressDetails()`.
* **`Driver`**
  * Instantiates `Address` and passes it into `new Employee("Alpha", "Beta", "EMP-DEV-106", address)`.

## Step 3: Wire the Dependency

In `Driver.java`, pass the created `Address` object directly as the fourth argument of the `Employee` constructor.

---

## Project Structure

```text
constructor-di-using-java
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

1. **Create Dependency**
   * `Driver.main()` constructs the `Address` instance first.
2. **Inject via Constructor**
   * `Address` is passed into `Employee`'s constructor.
3. **Display Details**
   * `employee.displayEmployeeDetails()` prints employee fields followed by `address.displayAddressDetails()`.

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
   cd spring-framework-projects/10-spring-core/20-dependency-injection/00-demonstrate-di-using-java/constructor-di-using-java
   ```
2. Open Eclipse and go to **File >> Import >> General >> Existing Projects into Workspace >> Next**.
3. Click **Browse**, select the `constructor-di-using-java` folder, and click **Finish**.
4. Open `Driver.java`, right-click >> **Run As >> Java Application**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
