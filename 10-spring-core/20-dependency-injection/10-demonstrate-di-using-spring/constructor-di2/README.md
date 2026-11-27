# Constructor Dependency Injection using Spring (Customer & BankAccount)

This project demonstrates **Constructor Dependency Injection** in Spring using **Java configuration** (`@Configuration` and `@Bean`), injecting a `BankAccount` (with an `AccountType` enum) into a `Customer` bean.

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

* **Constructor Injection**: `Customer` declares `BankAccount` as a constructor parameter (`Customer(String firstName, String lastName, BankAccount bankAccount)`), ensuring `Customer` cannot be instantiated without a `BankAccount`.
* **Enum Values in Beans**: `AccountType` (`SAVING`, `CURRENT`, `SALARY`) is passed into `BankAccount` directly in `SpringConfig`.

---

## Step 1: Create the Maven Project

Standard Maven Setup with these values:

| Field | Value |
|---|---|
| Archetype | `maven-archetype-quickstart` 1.1 |
| Group Id | `finance` |
| Artifact Id | `constructor-di2` |
| Version | `0.0.1-SNAPSHOT` |
| Package | `com.sbi` |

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
| `AccountType` | `com.sbi.beans` | Enum defining `SAVING`, `CURRENT`, and `SALARY`. |
| `BankAccount` | `com.sbi.beans` | Bean holding `accountNo` and `AccountType`. |
| `Customer` | `com.sbi.beans` | Bean holding `firstName`, `lastName`, and `BankAccount` injected via constructor. |
| `SpringConfig` | `com.sbi.config` | `@Configuration` class defining `bankAccount()` and `customer()` beans. |
| `App` | `com.sbi` | Main class that starts `AnnotationConfigApplicationContext`, prints details, and closes the context. |

* **`AccountType`**
  * Enum with constants `SAVING`, `CURRENT`, `SALARY`.
* **`BankAccount`**
  * Constructor initializes `accountNo` and `accountType`; `displayBankDetails()` prints both.
* **`Customer`**
  * Constructor injects `BankAccount` along with `firstName` and `lastName`.
  * `displayCustomerDetails()` prints customer name and calls `bankAccount.displayBankDetails()`.
* **`SpringConfig`**
  * Defines `@Bean public BankAccount bankAccount()` (`"123456"`, `AccountType.SALARY`) and passes `bankAccount()` into `new Customer("Alpha", "Beta", bankAccount())`.
* **`App`**
  * Boots `AnnotationConfigApplicationContext(SpringConfig.class)`, fetches `Customer.class`, calls `displayCustomerDetails()`, and closes the context.

## Step 4: Wire Beans in `SpringConfig.java`

In `SpringConfig.java`, pass `bankAccount()` into the `Customer` constructor inside `@Bean public Customer customer()`.

---

## Project Structure

```text
constructor-di2
├── src
│   ├── main
│   │   └── java
│   │       └── com
│   │           └── sbi
│   │               ├── beans
│   │               │   ├── AccountType.java
│   │               │   ├── BankAccount.java
│   │               │   └── Customer.java
│   │               ├── config
│   │               │   └── SpringConfig.java
│   │               └── App.java
│   └── test
│       └── java
│           └── com
│               └── sbi
│                   └── AppTest.java
├── pom.xml
└── README.md
```

## How It Works

1. **Create Container & `BankAccount` Bean**
   * `AnnotationConfigApplicationContext(SpringConfig.class)` instantiates `bankAccount` with `AccountType.SALARY`.
2. **Inject into `Customer` Constructor**
   * Spring creates `customer`, passing the managed `bankAccount` bean to its constructor.
3. **Display & Close**
   * `App.java` calls `customer.displayCustomerDetails()` and closes the `AnnotationConfigApplicationContext`.

---

## Run the Project

Open `App.java`, right-click >> **Run As >> Java Application**.

### Output

```text
First Name: Alpha
Last Name: Beta
Account No: 123456
Account Type: SALARY
```

## Clone the Project Locally

1. Open a terminal and run:
   ```bash
   git clone https://github.com/hiaadityahere/spring-framework-projects.git
   cd spring-framework-projects/10-spring-core/20-dependency-injection/10-demonstrate-di-using-spring/constructor-di2
   ```
2. Open Eclipse and go to **File >> Import >> Maven >> Existing Maven Projects >> Next**.
3. Click **Browse**, select the `constructor-di2` project folder, and click **Finish**.
4. Wait for Maven to download the dependencies, or right-click the project >> **Maven >> Update Project** (Alt+F5).
5. Open `App.java`, right-click >> **Run As >> Java Application**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
