# Setter Dependency Injection using Spring (Customer & BankAccount)

This project demonstrates **Setter Dependency Injection** in Spring using **Java configuration** (`@Configuration` and `@Bean`), injecting a `BankAccount` bean into `Customer` via `setBankAccount(BankAccount)`.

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

* **Setter Injection**: `Customer` is created with `firstName` and `lastName`, and its `BankAccount` dependency is injected afterward using `setBankAccount(BankAccount)`.
* **Optional / Reconfigurable Wiring**: Separating construction from dependency injection makes dependencies easy to swap or configure after object creation.

---

## Step 1: Create the Maven Project

Standard Maven Setup with these values:

| Field | Value |
|---|---|
| Archetype | `maven-archetype-quickstart` 1.1 |
| Group Id | `finance` |
| Artifact Id | `setter-di2` |
| Version | `0.0.1-SNAPSHOT` |
| Package | `com.pnb` |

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
| `AccountType` | `com.pnb.beans` | Enum defining `CURRENT`, `SALARY`, and `SAVING`. |
| `BankAccount` | `com.pnb.beans` | Bean holding `accountId` and `AccountType`. |
| `Customer` | `com.pnb.beans` | Bean exposing `setBankAccount(BankAccount)` for setter injection. |
| `SpringConfig` | `com.pnb.config` | `@Configuration` class defining `bankAccount()` and `customer()` beans. |
| `App` | `com.pnb` | Main class that initializes `AnnotationConfigApplicationContext` and prints details. |

* **`AccountType`**
  * Enum with constants `CURRENT`, `SALARY`, `SAVING`.
* **`BankAccount`**
  * Constructor initializes `accountId` and `accountType`; `displayAccountDetails()` prints both.
* **`Customer`**
  * Constructor accepts `firstName` and `lastName`.
  * `setBankAccount(BankAccount bankAccount)` injects the `BankAccount` dependency.
  * `displayCustomerDetails()` prints customer info and calls `bankAccount.displayAccountDetails()`.
* **`SpringConfig`**
  * Defines `@Bean public BankAccount bankAccount()` (`"123546789"`, `AccountType.SALARY`) and `@Bean public Customer customer()` calling `customer.setBankAccount(bankAccount())`.
* **`App`**
  * Starts `AnnotationConfigApplicationContext(SpringConfig.class)`, retrieves `Customer.class`, and calls `displayCustomerDetails()`.

## Step 4: Wire via Setter in `SpringConfig.java`

In `SpringConfig.java`, create `Customer("Alpha", "Beta")` inside `customer()` and inject the bank account with `customer.setBankAccount(bankAccount())`.

---

## Project Structure

```text
setter-di2
├── src
│   ├── main
│   │   └── java
│   │       └── com
│   │           └── pnb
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
│               └── pnb
│                   └── AppTest.java
├── pom.xml
└── README.md
```

## How It Works

1. **Initialize `AnnotationConfigApplicationContext`**
   * Loads `SpringConfig.class` and creates the `bankAccount` and `customer` beans.
2. **Inject via Setter**
   * `customer.setBankAccount(bankAccount())` wires the `BankAccount` bean into `Customer`.
3. **Display Details**
   * `App.java` calls `customer.displayCustomerDetails()`.

---

## Run the Project

Open `App.java`, right-click >> **Run As >> Java Application**.

### Output

```text
First Name: Alpha
Last Name: Beta
Account Details: 
Account ID: 123546789
Account Type: SALARY
```

## Clone the Project Locally

1. Open a terminal and run:
   ```bash
   git clone https://github.com/hiaadityahere/spring-framework-projects.git
   cd spring-framework-projects/10-spring-core/20-dependency-injection/10-demonstrate-di-using-spring/setter-di2
   ```
2. Open Eclipse and go to **File >> Import >> Maven >> Existing Maven Projects >> Next**.
3. Click **Browse**, select the `setter-di2` project folder, and click **Finish**.
4. Wait for Maven to download the dependencies, or right-click the project >> **Maven >> Update Project** (Alt+F5).
5. Open `App.java`, right-click >> **Run As >> Java Application**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
