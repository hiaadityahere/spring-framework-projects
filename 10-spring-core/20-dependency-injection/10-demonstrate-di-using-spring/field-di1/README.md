# Field Dependency Injection using Spring (Customer & BankAccount)

This project demonstrates **Field Dependency Injection** in Spring using **`@Autowired`** on a `private` field while defining the beans in **Java configuration** (`@Configuration` and `@Bean`).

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

* **Spring Field Injection (`@Autowired`)**: Annotating `@Autowired private BankAccount bankAccount;` lets Spring's container inject the matching bean by type using reflection—even when the field is `private` and not passed via constructor or setter.
* **Post-Construction Injection with `@Bean`**: `SpringConfig` constructs `new Customer("Alpha", "Beta")` without `BankAccount`; Spring then populates the `@Autowired` `bankAccount` field automatically.

---

## Step 1: Create the Maven Project

Standard Maven Setup with these values:

| Field | Value |
|---|---|
| Archetype | `maven-archetype-quickstart` 1.1 |
| Group Id | `finance` |
| Artifact Id | `field-di` |
| Version | `0.0.1-SNAPSHOT` |
| Package | `com.hdfc` |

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
| `AccountType` | `com.hdfc.bean` | Enum defining `SALARY`, `SAVING`, and `CURRENT`. |
| `BankAccount` | `com.hdfc.bean` | Bean holding `accountId` and `AccountType`. |
| `Customer` | `com.hdfc.bean` | Bean with an `@Autowired` `private BankAccount bankAccount` field. |
| `SpringConfig` | `com.hdfc.config` | `@Configuration` class defining `bankAccount()` and `customer()` beans. |
| `App` | `com.hdfc` | Main class that runs `AnnotationConfigApplicationContext`, prints details, and closes the context. |

* **`AccountType`**
  * Enum with constants `SALARY`, `SAVING`, `CURRENT`.
* **`BankAccount`**
  * Constructor initializes `accountId` and `accountType`; `displayAccountDetails()` prints both.
* **`Customer`**
  * Constructor accepts only `firstName` and `lastName`.
  * `@Autowired private BankAccount bankAccount;` receives the `BankAccount` bean via field injection.
* **`SpringConfig`**
  * Defines `@Bean public BankAccount bankAccount()` (`"123456789"`, `AccountType.SALARY`) and `@Bean public Customer customer()` (`"Alpha"`, `"Beta"`).
* **`App`**
  * Boots `AnnotationConfigApplicationContext(SpringConfig.class)`, fetches `Customer.class`, calls `displayCustomerDetails()`, and closes the context.

## Step 4: Annotate the Field with `@Autowired`

In `Customer.java`, place `@Autowired` on `private BankAccount bankAccount;`. Spring automatically locates the `BankAccount` bean registered in `SpringConfig` and injects it by type.

---

## Project Structure

```text
field-di1
├── src
│   ├── main
│   │   └── java
│   │       └── com
│   │           └── hdfc
│   │               ├── bean
│   │               │   ├── AccountType.java
│   │               │   ├── BankAccount.java
│   │               │   └── Customer.java
│   │               ├── config
│   │               │   └── SpringConfig.java
│   │               └── App.java
│   └── test
│       └── java
│           └── com
│               └── hdfc
│                   └── AppTest.java
├── pom.xml
└── README.md
```

## How It Works

1. **Create Beans in `SpringConfig`**
   * `AnnotationConfigApplicationContext` instantiates `bankAccount` and `customer` (initially with `bankAccount == null`).
2. **Process `@Autowired` Field**
   * Spring's `AutowiredAnnotationBeanPostProcessor` inspects `Customer`, finds `@Autowired` on `bankAccount`, and injects the `BankAccount` bean.
3. **Display & Close**
   * `App.java` calls `customer.displayCustomerDetails()` and closes the context.

---

## Run the Project

Open `App.java`, right-click >> **Run As >> Java Application**.

### Output

```text
First Name: Alpha
Last Name: Beta
Account Details: 
Account ID: 123456789
Account Type: SALARY
```

## Clone the Project Locally

1. Open a terminal and run:
   ```bash
   git clone https://github.com/hiaadityahere/spring-framework-projects.git
   cd spring-framework-projects/10-spring-core/20-dependency-injection/10-demonstrate-di-using-spring/field-di1
   ```
2. Open Eclipse and go to **File >> Import >> Maven >> Existing Maven Projects >> Next**.
3. Click **Browse**, select the `field-di1` project folder, and click **Finish**.
4. Wait for Maven to download the dependencies, or right-click the project >> **Maven >> Update Project** (Alt+F5).
5. Open `App.java`, right-click >> **Run As >> Java Application**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
