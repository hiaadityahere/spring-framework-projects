# Spring Framework Projects

A structured collection of hands-on mini-projects built while learning **Spring Core** and **Spring Web MVC** in Eclipse IDE. Each project focuses on a specific concept and includes its own `README.md` (and step-by-step PDF guides where noted).

## Tech Stack

* Java 17
* Maven
* Spring Context `6.1.21` / `6.2.19`
* Spring Web MVC `6.1.21`
* Apache Tomcat `10.1`
* Eclipse IDE

## Prerequisites

* Java 17
* Maven
* Apache Tomcat 10.1 (required for Spring Web MVC 6 / Jakarta EE)
* Eclipse IDE (for Enterprise Java and Web Developers)
* Git

---

## Repository Structure

```text
spring-framework-projects
├── 10-spring-core
│   ├── 00-ioc-container
│   │   ├── 00-bean-factory
│   │   └── 10-application-context
│   ├── 10-spring-managed-beans
│   ├── 20-dependency-injection
│   │   ├── 00-demonstrate-di-using-java
│   │   └── 10-demonstrate-di-using-spring
│   └── 30-qualifier-primary
├── 20-spring-web-mvc
│   ├── 00-front-controller
│   ├── 10-ways-to-send-data-from-client-to-server
│   │   ├── 00-request-param
│   │   ├── 10-path-variable
│   │   └── 20-model-attribute
│   └── 20-returning-views-from-controller
├── .gitignore
└── README.md
```

---

## Projects Index

### 1. Spring Core (`10-spring-core`)

#### IoC Container (`00-ioc-container`)

| Project | Concept | Docs |
|---|---|---|
| `spring-beanfactory-java-config` | `BeanFactory` (`DefaultListableBeanFactory`), lazy loading, manual `@Configuration` processing | [README](./10-spring-core/00-ioc-container/00-bean-factory/spring-beanfactory-java-config/README.md) · [PDF](./10-spring-core/00-ioc-container/00-bean-factory/spring-beanfactory-java-config/docs/spring-beanfactory-java-config.pdf) |
| `spring-applicationcontext-java-config` | `AnnotationConfigApplicationContext`, eager loading, automatic `@Configuration` processing | [README](./10-spring-core/00-ioc-container/10-application-context/spring-applicationcontext-java-config/spring-applicationcontext-java-config/README.md) · [PDF](./10-spring-core/00-ioc-container/10-application-context/spring-applicationcontext-java-config/spring-applicationcontext-java-config/docs/spring-applicationcontext-java-config.pdf) |

#### Spring Managed Beans (`10-spring-managed-beans`)

| Project | Concept | Docs |
|---|---|---|
| `spring-managed-beans-using-xml-type` | XML `<bean>` definitions with setter (`<property>`) and constructor (`<constructor-arg>`) injection | [README](./10-spring-core/10-spring-managed-beans/spring-managed-beans-using-xml-type/README.md) · [PDF](./10-spring-core/10-spring-managed-beans/spring-managed-beans-using-xml-type/docs/spring-managed-beans-using-xml-type.pdf) |
| `spring-managed-beans-using-using-xml-type2` | Layered order flow (`Order`, `OrderRepository`, `OrderService`) wired in `beans.xml` with `ref` | [README](./10-spring-core/10-spring-managed-beans/spring-managed-beans-using-xml-type2/spring-managed-beans-using-using-xml-type2/README.md) |
| `employee-management-application-using-xml-type` | Nested custom beans (`Address`, `Department` into `Employee`) using `value` and `ref` in XML | [README](./10-spring-core/10-spring-managed-beans/employee-management-application-using-xml-type/README.md) · [PDF](./10-spring-core/10-spring-managed-beans/employee-management-application-using-xml-type/docs/spring-manages-nested-beans-xml-type.pdf) |
| `spring-managed-beans-using-java-type` | `@Configuration` & `@Bean` with explicit bean names and default method-name bean IDs | [README](./10-spring-core/10-spring-managed-beans/spring-managed-beans-using-java-type/README.md) · [PDF](./10-spring-core/10-spring-managed-beans/spring-managed-beans-using-java-type/docs/spring-managed-beans-using-java-type.pdf) |
| `spring-managed-beans-using-java-type2` | Layered order flow wired with `@Configuration` and `@Bean` | [README](./10-spring-core/10-spring-managed-beans/spring-managed-beans-using-java-type2/README.md) |
| `employee-management-application-using-java-type` | Multiple `Employee`, `Department`, and `Address` beans wired with `@Qualifier` on `@Bean` parameters | [README](./10-spring-core/10-spring-managed-beans/employee-management-application-using-java-type/README.md) · [PDF](./10-spring-core/10-spring-managed-beans/employee-management-application-using-java-type/docs/employee-management-application-using-java-type.pdf) |
| `spring-managed-beans-using-annotation-type` | `@Component`, `@ComponentScan`, and `@Value` injection | [README](./10-spring-core/10-spring-managed-beans/spring-managed-beans-using-annotation-type/README.md) · [PDF](./10-spring-core/10-spring-managed-beans/spring-managed-beans-using-annotation-type/docs/spring-managed-beans-using-annotation-type.pdf) |
| `spring-managed-beans-using-annotation-based-configuration2` | Layered order flow using `@Component`, `@ComponentScan`, and `@Autowired` | [README](./10-spring-core/10-spring-managed-beans/spring-managed-beans-using-annotation-based-configuration2/README.md) |

#### Dependency Injection (`20-dependency-injection`)

| Project | Concept | Docs |
|---|---|---|
| `constructor-di-using-java` | Constructor injection using plain Java (no Spring) | [README](./10-spring-core/20-dependency-injection/00-demonstrate-di-using-java/constructor-di-using-java/README.md) |
| `field-di-using-java` | Field injection using plain Java (no Spring) | [README](./10-spring-core/20-dependency-injection/00-demonstrate-di-using-java/field-di-using-java/README.md) |
| `setter-di-using-java` | Setter injection using plain Java (no Spring) | [README](./10-spring-core/20-dependency-injection/00-demonstrate-di-using-java/setter-di-using-java/README.md) |
| `constructor-di1` | Spring constructor injection (`Employee` & `Address`) via Java Config | [README](./10-spring-core/20-dependency-injection/10-demonstrate-di-using-spring/constructor-di1/README.md) |
| `constructor-di2` | Spring constructor injection (`Customer`, `BankAccount`, `AccountType` enum) via Java Config | [README](./10-spring-core/20-dependency-injection/10-demonstrate-di-using-spring/constructor-di2/README.md) |
| `field-di1` | Spring field injection (`@Autowired` on `private BankAccount`) | [README](./10-spring-core/20-dependency-injection/10-demonstrate-di-using-spring/field-di1/README.md) |
| `field-di2` | Spring field injection with multiple `@Autowired` dependencies (`Order`, `Address` in `User`) | [README](./10-spring-core/20-dependency-injection/10-demonstrate-di-using-spring/field-di2/README.md) |
| `setter-di1` | Spring setter injection (`Employee` & `Address`) via Java Config | [README](./10-spring-core/20-dependency-injection/10-demonstrate-di-using-spring/setter-di1/README.md) |
| `setter-di2` | Spring setter injection (`Customer`, `BankAccount`, `AccountType` enum) via Java Config | [README](./10-spring-core/20-dependency-injection/10-demonstrate-di-using-spring/setter-di2/README.md) |

#### `@Qualifier` & `@Primary` (`30-qualifier-primary`)

| Project | Concept | Docs |
|---|---|---|
| `qualifier-primary-using-annotation-based1` | Resolving interface ambiguity (`Payment`) using `@Primary` and `@Qualifier` | [README](./10-spring-core/30-qualifier-primary/20-qualifier-primary-using-annotation-type/qualifier-primary-using-annotation-based1/README.md) |

---

### 2. Spring Web MVC (`20-spring-web-mvc`)

#### Front Controller (`00-front-controller`)

| Project | Concept | Docs |
|---|---|---|
| `pnr-checker` | Front Controller (`DispatcherServlet`), `@Controller`, `@GetMapping`, `@ResponseBody` | [README](./20-spring-web-mvc/00-front-controller/pnr-checker/README.md) |

#### Sending Data from Client to Server (`10-ways-to-send-data-from-client-to-server`)

| Project | Concept | Docs |
|---|---|---|
| `amazon-order` | Handling `GET` form submissions with `@GetMapping` and `@RequestParam` | [README](./20-spring-web-mvc/10-ways-to-send-data-from-client-to-server/00-request-param/amazon-order/README.md) |
| `amazon-order-management-and-tracking-system` | Multi-endpoint order management (`place`, `track`, `all`, `cancel`) with `@GetMapping`, `@PostMapping`, `@RequestParam` | [README](./20-spring-web-mvc/10-ways-to-send-data-from-client-to-server/00-request-param/amazon-order-management-and-tracking-system/README.md) |
| `instagram-signup` | Handling `POST` form submissions with `@PostMapping` and `@RequestParam` | [README](./20-spring-web-mvc/10-ways-to-send-data-from-client-to-server/00-request-param/instagram-signup/README.md) |
| `food-delivery-order-tracker` | Extracting dynamic URL segments using `@PathVariable` and `@RequestMapping` | [README](./20-spring-web-mvc/10-ways-to-send-data-from-client-to-server/10-path-variable/food-delivery-order-tracker/README.md) |
| `railway-pnr-status-checker` | Binding `POST` form fields to a POJO (`Booking`) using `@ModelAttribute` | [README](./20-spring-web-mvc/10-ways-to-send-data-from-client-to-server/20-model-attribute/railway-pnr-status-checker/railway-pnr-status-checker/README.md) |

#### Returning Views from Controller (`20-returning-views-from-controller`)

| Project | Concept | Docs |
|---|---|---|
| `employee-mgmt` | Employee registration with `@ModelAttribute`, `Model`, and `InternalResourceViewResolver` JSP view | [README](./20-spring-web-mvc/20-returning-views-from-controller/employee-management-system/employee-mgmt/README.md) |
| `order-status` | Returning logical view names via `InternalResourceViewResolver` and passing `Model` attributes to JSP | [README](./20-spring-web-mvc/20-returning-views-from-controller/order-status/order-status/README.md) |
| `rapido-project` (`rapido-booking`) | Multi-page booking flow with `@ModelAttribute`, `Model`, and JSP views | [README](./20-spring-web-mvc/20-returning-views-from-controller/rapido-project/README.md) |

---

## Clone & Run Locally

1. Clone the repository:
   ```bash
   git clone https://github.com/hiaadityahere/spring-framework-projects.git
   cd spring-framework-projects
   ```
2. **For Maven projects (`10-spring-core` & `20-spring-web-mvc`):**
   * Open Eclipse >> **File >> Import >> Maven >> Existing Maven Projects >> Next**.
   * Browse to any individual project folder (the folder containing `pom.xml`) and click **Finish**.
   * Run **Spring Core** projects via `App.java` >> **Run As >> Java Application**.
   * Run **Spring Web MVC** projects by configuring **Apache Tomcat v10.1** in Eclipse and selecting **Run As >> Run on Server**.
3. **For plain-Java DI projects (`00-demonstrate-di-using-java`):**
   * Open Eclipse >> **File >> Import >> General >> Existing Projects into Workspace >> Next**.
   * Browse to the project folder, click **Finish**, and run `Driver.java` >> **Run As >> Java Application**.

## Author

* **Aaditya Kumar:** [linkedin.com/in/hiaadityahere](https://www.linkedin.com/in/hiaadityahere)
