# Field Dependency Injection using Spring (User, Order & Address)

This project demonstrates **Field Dependency Injection** with multiple dependencies in Spring using **`@Autowired`** on `private` fields (`Order` and `Address`) inside `User`, configured via **Java configuration** (`@Configuration` and `@Bean`).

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

* **Multiple Field Injections**: A single bean (`User`) can declare multiple `@Autowired` fields (`lastOrder` and `address`), and Spring resolves and injects each one by type.
* **No Setter or Constructor Wiring Needed**: `SpringConfig` only constructs `new User("USR-123", "Alpha", "Beta")`; Spring injects `Order` and `Address` automatically after instantiation.

---

## Step 1: Create the Maven Project

Standard Maven Setup with these values:

| Field | Value |
|---|---|
| Archetype | `maven-archetype-quickstart` 1.1 |
| Group Id | `order` |
| Artifact Id | `field-di2` |
| Version | `0.0.1-SNAPSHOT` |
| Package | `com.zepto` |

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
| `PaymentType` | `com.zepto.beans` | Enum defining `PREPAID` and `POSTPAID`. |
| `Address` | `com.zepto.beans` | Bean holding `city` and `country`. |
| `Order` | `com.zepto.beans` | Bean holding `orderId`, `productName`, and `PaymentType`. |
| `User` | `com.zepto.beans` | Bean with `@Autowired` `lastOrder` and `address` fields. |
| `SpringConfig` | `com.zepto.config` | `@Configuration` class defining `order`, `address`, and `user` beans. |
| `App` | `com.zepto` | Main class that runs `AnnotationConfigApplicationContext`, displays user details, and closes the context. |

* **`PaymentType`**
  * Enum with values `PREPAID` and `POSTPAID`.
* **`Address`**
  * Stores `city` and `country` and prints them in `displayAddressDetails()`.
* **`Order`**
  * Stores `orderId`, `productName`, and `paymentType` and prints them in `displayOrderDetails()`.
* **`User`**
  * Constructor takes `userId`, `firstName`, and `lastname`.
  * Declares `@Autowired private Order lastOrder;` and `@Autowired private Address address;`.
  * `displayUserDetails()` prints user fields along with `lastOrder.displayOrderDetails()` and `address.displayAddressDetails()`.
* **`SpringConfig`**
  * Defines `@Bean` methods for `order()`, `address()`, and `user()`.
* **`App`**
  * Starts `AnnotationConfigApplicationContext(SpringConfig.class)`, gets `User.class`, calls `displayUserDetails()`, and closes the context.

## Step 4: Annotate Multiple Fields with `@Autowired`

In `User.java`, annotate both `lastOrder` and `address` with `@Autowired`. Spring matches each field by type to the `Order` and `Address` beans defined in `SpringConfig`.

---

## Project Structure

```text
field-di2
├── src
│   ├── main
│   │   └── java
│   │       └── com
│   │           └── zepto
│   │               ├── beans
│   │               │   ├── Address.java
│   │               │   ├── Order.java
│   │               │   ├── PaymentType.java
│   │               │   └── User.java
│   │               ├── config
│   │               │   └── SpringConfig.java
│   │               └── App.java
│   └── test
│       └── java
│           └── com
│               └── zepto
│                   └── AppTest.java
├── pom.xml
└── README.md
```

## How It Works

1. **Create Beans in `SpringConfig`**
   * `AnnotationConfigApplicationContext` instantiates `order`, `address`, and `user`.
2. **Inject `@Autowired` Fields**
   * Spring resolves `Order` into `user.lastOrder` and `Address` into `user.address` via reflection.
3. **Display & Close**
   * `App.java` calls `user.displayUserDetails()` and closes the container.

---

## Run the Project

Open `App.java`, right-click >> **Run As >> Java Application**.

### Output

```text
User ID: USR-123
First Name: Alpha
Last Name: Beta
Last Order Details: 
Order ID: ORD-123
Product Name: Sony Camera Lens f-15c
Payment Type: PREPAID
Address: 
City: BLR
Country: India
```

## Clone the Project Locally

1. Open a terminal and run:
   ```bash
   git clone https://github.com/hiaadityahere/spring-framework-projects.git
   cd spring-framework-projects/10-spring-core/20-dependency-injection/10-demonstrate-di-using-spring/field-di2
   ```
2. Open Eclipse and go to **File >> Import >> Maven >> Existing Maven Projects >> Next**.
3. Click **Browse**, select the `field-di2` project folder, and click **Finish**.
4. Wait for Maven to download the dependencies, or right-click the project >> **Maven >> Update Project** (Alt+F5).
5. Open `App.java`, right-click >> **Run As >> Java Application**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
