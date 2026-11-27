# Spring Managed Beans using XML Configuration

This project demonstrates how Spring creates and manages `User` beans using an XML configuration file (`beans.xml`) with both **Setter Injection** (`<property>`) and **Constructor Injection** (`<constructor-arg>` by order, index, and type).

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

* **Spring Bean**: A Java object instantiated, configured, and managed by the Spring IoC Container.
* **Setter Injection (`<property>`)**: Spring calls the no-arg constructor first and then invokes setter methods (`setId`, `setName`, `setType`, `setLocation`).
* **Constructor Injection (`<constructor-arg>`)**: Spring passes values directly into the parameterized constructor, matching arguments by declaration order, `index`, or `type`.
* **Bean Retrieval**: `context.getBean("user1", User.class)` is type-safe, while `(User) context.getBean("user2")` uses explicit downcasting.

---

## Step 1: Create the Maven Project

Standard Maven Setup with these values:

| Field | Value |
|---|---|
| Archetype | `maven-archetype-quickstart` 1.1 |
| Group Id | `com.amazon.user` |
| Artifact Id | `spring-managed-beans-using-xml-type` |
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
| `User` | `com.amazon.user` | POJO with `id`, `name`, `type`, `location`, constructors, and getters/setters. |
| `App` | `com.amazon.user` | Main class that loads `beans.xml` and prints all five `User` beans. |

* **`User`**
  * Provides both a default no-arg constructor (required for setter injection) and a parameterized constructor (required for constructor injection).
  * Exposes getters/setters and `displayUserInfo()`.
* **`App`**
  * Loads `beans.xml` via `ClassPathXmlApplicationContext`, retrieves `user1` through `user5`, and calls `displayUserInfo()` on each.

Full code is available in the [PDF](./docs/spring-managed-beans-using-xml-type.pdf).

## Step 4: Configure Beans in `beans.xml`

In `src/main/resources/beans.xml`, define five `User` beans:
* `user1`, `user2`: Configured with `<property>` tags (setter injection).
* `user3`: Configured with `<constructor-arg value="..." />` in parameter order.
* `user4`: Configured with `<constructor-arg index="..." value="..." />`.
* `user5`: Configured with `<constructor-arg type="..." value="..." />`.

---

## Project Structure

```text
spring-managed-beans-using-xml-type
├── docs
│   └── spring-managed-beans-using-xml-type.pdf
├── src
│   ├── main
│   │   ├── java
│   │   │   └── com
│   │   │       └── amazon
│   │   │           └── user
│   │   │               ├── App.java
│   │   │               └── User.java
│   │   └── resources
│   │       └── beans.xml
│   └── test
│       └── java
│           └── com
│               └── amazon
│                   └── user
│                       └── spring_managed_beans_using_xml_type
│                           └── AppTest.java
├── pom.xml
└── README.md
```

## How It Works

1. **Load `beans.xml`**
   * `ClassPathXmlApplicationContext("beans.xml")` reads the XML metadata and creates all five `User` beans.
2. **Inject Properties & Constructor Arguments**
   * Spring uses setters for `user1`/`user2` and the 4-arg constructor for `user3`/`user4`/`user5`.
3. **Retrieve & Display**
   * `App.java` requests each bean from the container and invokes `displayUserInfo()`.

---

## Run the Project

Open `App.java`, right-click >> **Run As >> Java Application**.

### Output

```text
User [id=101, name=Alpha, type=Non-Prime, location=BLR]
User [id=102, name=Beta, type=Prime, location=HYD]
User [id=103, name=Charlie, type=Prime, location=CHN]
User [id=104, name=Delta, type=Non-Prime, location=BBN]
User [id=105, name=Epsilon, type=Prime, location=KOL]
```

## Clone the Project Locally

1. Open a terminal and run:
   ```bash
   git clone https://github.com/hiaadityahere/spring-framework-projects.git
   cd spring-framework-projects/10-spring-core/10-spring-managed-beans/spring-managed-beans-using-xml-type
   ```
2. Open Eclipse and go to **File >> Import >> Maven >> Existing Maven Projects >> Next**.
3. Click **Browse**, select the `spring-managed-beans-using-xml-type` project folder, and click **Finish**.
4. Wait for Maven to download the dependencies, or right-click the project >> **Maven >> Update Project** (Alt+F5).
5. Open `App.java`, right-click >> **Run As >> Java Application**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
