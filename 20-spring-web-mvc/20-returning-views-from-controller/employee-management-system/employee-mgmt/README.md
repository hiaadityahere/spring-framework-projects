# Zoho Employee Management System (Spring Web MVC `@ModelAttribute`, `Model` & JSP Views)

This Spring Web MVC web application demonstrates registering an employee through a `POST` form bound with **`@ModelAttribute`**, passing the employee details via **`Model`**, and returning a JSP view resolved by **`InternalResourceViewResolver`**.

## Tech Stack

* Java 17
* Maven
* Spring Web MVC 6.1.21
* Apache Tomcat 10.1
* JSP / EL / HTML / CSS
* Eclipse IDE

## Prerequisites

* Java 17
* Maven
* Apache Tomcat 10.1 (required for Spring 6 / Jakarta EE `jakarta.servlet`)
* Eclipse IDE (for Enterprise Java and Web Developers)
* Git

## Concept

* **`@ModelAttribute` Form Binding**: Binds all five `POST` form fields (`fullName`, `department`, `doj`, `salary`, `workLocation`) directly into an `Employee` POJO.
* **Returning a View Name (`InternalResourceViewResolver`)**: `EmployeeController.registerUser(...)` returns `"user-registration"` (without `@ResponseBody`), which Spring resolves to `/WEB-INF/views/user-registration.jsp`.
* **`Model` & JSP EL (`${...}`)**: Controller adds attributes to `Model`, and `user-registration.jsp` (`isELIgnored="false"`) displays them in the confirmation card.

---

## Step 1: Create the Maven Project

Standard Maven Webapp Setup with these values:

| Field | Value |
|---|---|
| Archetype | `maven-archetype-webapp` |
| Group Id | `management` |
| Artifact Id | `employee-mgmt` |
| Version | `0.0.1-SNAPSHOT` |
| Packaging | `war` |

## Step 2: Add Dependencies

Add the dependency inside `<dependencies>` in `pom.xml`.

```xml
<dependency>
    <groupId>org.springframework</groupId>
    <artifactId>spring-webmvc</artifactId>
    <version>6.1.21</version>
</dependency>
```

## Step 3: Create the Classes

| Class | Package | Purpose |
|---|---|---|
| `Employee` | `com.zoho.model` | Model POJO holding `fullName`, `department`, `doj`, `salary`, and `workLocation`. |
| `EmployeeController` | `com.zoho.controller` | Spring MVC `@Controller` handling `POST /registerUser` and returning the `"user-registration"` view. |

* **`Employee`**
  * Defines private fields `fullName`, `department`, `doj`, `salary`, and `workLocation` with getters and setters matching the HTML input names.
* **`EmployeeController`**
  * Annotated with `@Controller`.
  * `registerUser(@ModelAttribute Employee employee, Model model)` (`@PostMapping("registerUser")`) copies each property from `employee` into `model` and returns `"user-registration"`.

## Step 4: Configure `web.xml`, `emp-mgmt-servlet.xml`, and JSP Views

1. **`src/main/webapp/WEB-INF/web.xml`**: Registers `org.springframework.web.servlet.DispatcherServlet` with `<servlet-name>emp-mgmt</servlet-name>` and maps it to `<url-pattern>/</url-pattern>`.
2. **`src/main/webapp/WEB-INF/emp-mgmt-servlet.xml`**: Configures `RequestMappingHandlerMapping`, `InternalResourceViewResolver` (`prefix="/WEB-INF/views/"`, `suffix=".jsp"`), and `<context:component-scan base-package="com.zoho" />`.
3. **JSP Views**:
   * `src/main/webapp/index.jsp`: Zoho Employee Registration form (`POST registerUser`) collecting `fullName`, `department`, `doj`, `salary`, and `workLocation`.
   * `src/main/webapp/WEB-INF/views/user-registration.jsp` (`isELIgnored="false"`): Displays the registration confirmation card using `${fullName}`, `${department}`, `${doj}`, `₹ ${salary}`, and `${workLocation}`.

---

## Project Structure

```text
employee-mgmt
├── src
│   └── main
│       ├── java
│       │   └── com
│       │       └── zoho
│       │           ├── controller
│       │           │   └── EmployeeController.java
│       │           └── model
│       │               └── Employee.java
│       └── webapp
│           ├── META-INF
│           │   └── MANIFEST.MF
│           ├── WEB-INF
│           │   ├── views
│           │   │   └── user-registration.jsp
│           │   ├── emp-mgmt-servlet.xml
│           │   └── web.xml
│           └── index.jsp
├── pom.xml
└── README.md
```

## How It Works

1. **Open Registration Form (`index.jsp`)**
   * Requesting `http://localhost:8080/employee-mgmt/` displays the Zoho Employee Registration form.
2. **Submit `POST /registerUser`**
   * Submitting the form sends all five fields to `emp-mgmt` `DispatcherServlet`, which binds them into `Employee` via `@ModelAttribute`.
3. **Populate `Model` & Render JSP View**
   * `EmployeeController.registerUser(...)` adds the employee details to `Model` and returns `"user-registration"`, resolved to `/WEB-INF/views/user-registration.jsp`.

---

## Run the Project

1. In Eclipse, ensure **Apache Tomcat v10.1** is configured under **Window >> Preferences >> Server >> Runtime Environments** (Tomcat 9 or older will not work with Spring 6).
2. Right-click the `employee-mgmt` project >> **Run As >> Run on Server**.
3. Select **Apache Tomcat v10.1 Server** and click **Finish**.
4. Open `http://localhost:8080/employee-mgmt/` in your browser, fill out the employee details, and click **Register Employee**.

*(Optional CLI build)*: Run `mvn clean package` and deploy `target/employee-mgmt.war` to `<tomcat-10.1>/webapps/`.

### Output

**Browser (`user-registration.jsp`):**

Displays the **Registration Successful!** card with:
* Full Name: `<entered fullName>`
* Department: `<entered department>`
* Date of Joining: `<entered doj>`
* Salary: `₹ <entered salary>`
* Work Location: `<entered workLocation>`

## Clone the Project Locally

1. Open a terminal and run:
   ```bash
   git clone https://github.com/hiaadityahere/spring-framework-projects.git
   cd spring-framework-projects/20-spring-web-mvc/20-returning-views-from-controller/employee-management-system/employee-mgmt
   ```
2. Open Eclipse and go to **File >> Import >> Maven >> Existing Maven Projects >> Next**.
3. Click **Browse**, select the `employee-mgmt` project folder, and click **Finish**.
4. Wait for Maven to download the dependencies, or right-click the project >> **Maven >> Update Project** (Alt+F5).
5. Ensure **Apache Tomcat v10.1** is configured in Eclipse, then right-click the project >> **Run As >> Run on Server**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
