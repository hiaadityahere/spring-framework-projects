# `@Qualifier` and `@Primary` using Annotation Configuration

This project demonstrates how Spring resolves **bean ambiguity** when multiple implementations (`CardPayment`, `NetBankingPayment`, `UpiPayment`) of the `Payment` interface exist, using **`@Primary`** and **`@Qualifier`**.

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

* **Ambiguity (`NoUniqueBeanDefinitionException`)**: When an interface (`Payment`) has multiple `@Component` implementations, `@Autowired` by type alone fails unless Spring knows which one to choose.
* **`@Primary`**: Marks a default implementation (`UpiPayment`) to be injected whenever no `@Qualifier` is specified.
* **`@Qualifier`**: Explicitly selects a specific bean by name (e.g., `@Qualifier("netBankingPayment")`), **overriding `@Primary`** at the injection point.

---

## Step 1: Create the Maven Project

Standard Maven Setup with these values:

| Field | Value |
|---|---|
| Archetype | `maven-archetype-quickstart` 1.1 |
| Group Id | `com.irctc` |
| Artifact Id | `qualifier-primary1` |
| Version | `0.0.1-SNAPSHOT` |
| Package | `com.irctc` |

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

| Class / Interface | Package | Purpose |
|---|---|---|
| `Payment` | `com.irctc.payment` | Interface declaring `pay(double amount)`. |
| `CardPayment` | `com.irctc.payment` | `@Component("cardPayment")` implementation for card payments. |
| `NetBankingPayment` | `com.irctc.payment` | `@Component("netBankingPayment")` implementation for net banking. |
| `UpiPayment` | `com.irctc.payment` | `@Component("upiPayment")` + `@Primary` default UPI implementation. |
| `TicketBookingService` | `com.irctc.service` | Service bean injecting `Payment` with `@Qualifier("netBankingPayment")`. |
| `SpringConfig` | `com.irctc.config` | Configuration class enabling `@ComponentScan(basePackages = "com.irctc")`. |
| `App` | `com.irctc` | Main class that runs `AnnotationConfigApplicationContext`, books a ticket, and closes the context. |

* **`Payment`**
  * Contract with `void pay(double amount);`.
* **`CardPayment`, `NetBankingPayment`, `UpiPayment`**
  * Three `@Component` implementations of `Payment`. `UpiPayment` is marked with `@Primary` as the default fallback.
* **`TicketBookingService`**
  * Annotated with `@Component`.
  * Constructor injects `Payment` using `@Autowired` and `@Qualifier("netBankingPayment")` (also includes a commented-out field injection snippet with `@Qualifier("cardPayment")` for comparison).
  * `bookTicket()` pays `1850.00` via the injected `Payment` bean.
* **`SpringConfig`**
  * Annotated with `@Configuration` and `@ComponentScan(basePackages = "com.irctc")`.
* **`App`**
  * Starts `AnnotationConfigApplicationContext(SpringConfig.class)`, retrieves `TicketBookingService`, calls `bookTicket()`, and closes the context.

## Step 4: Configure `@Primary` and `@Qualifier`

Mark `UpiPayment` with `@Primary` and annotate `TicketBookingService`'s constructor parameter with `@Qualifier("netBankingPayment")`. Removing `@Qualifier` falls back to `UpiPayment`; changing the qualifier name switches to `cardPayment` or `upiPayment`.

---

## Project Structure

```text
qualifier-primary-using-annotation-based1
├── src
│   ├── main
│   │   └── java
│   │       └── com
│   │           └── irctc
│   │               ├── config
│   │               │   └── SpringConfig.java
│   │               ├── payment
│   │               │   ├── CardPayment.java
│   │               │   ├── NetBankingPayment.java
│   │               │   ├── Payment.java
│   │               │   └── UpiPayment.java
│   │               ├── service
│   │               │   └── TicketBookingService.java
│   │               └── App.java
│   └── test
│       └── java
│           └── com
│               └── irctc
│                   └── AppTest.java
├── pom.xml
└── README.md
```

## How It Works

1. **Component Scan**
   * `AnnotationConfigApplicationContext(SpringConfig.class)` scans `com.irctc` and registers `cardPayment`, `netBankingPayment`, `upiPayment`, and `ticketBookingService`.
2. **Resolve `@Qualifier` Over `@Primary`**
   * Even though `UpiPayment` has `@Primary`, `TicketBookingService` specifies `@Qualifier("netBankingPayment")`, so Spring injects `NetBankingPayment`.
3. **Book Ticket & Close**
   * `App.java` invokes `bookingService.bookTicket()` and closes the context.

---

## Run the Project

Open `App.java`, right-click >> **Run As >> Java Application**.

### Output

```text
Booking IRCTC train ticket...
Payment of INR 1850.0 using Net Banking
Ticket booked successfully!
```

## Clone the Project Locally

1. Open a terminal and run:
   ```bash
   git clone https://github.com/hiaadityahere/spring-framework-projects.git
   cd spring-framework-projects/10-spring-core/30-qualifier-primary/20-qualifier-primary-using-annotation-type/qualifier-primary-using-annotation-based1
   ```
2. Open Eclipse and go to **File >> Import >> Maven >> Existing Maven Projects >> Next**.
3. Click **Browse**, select the `qualifier-primary-using-annotation-based1` project folder, and click **Finish**.
4. Wait for Maven to download the dependencies, or right-click the project >> **Maven >> Update Project** (Alt+F5).
5. Open `App.java`, right-click >> **Run As >> Java Application**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
