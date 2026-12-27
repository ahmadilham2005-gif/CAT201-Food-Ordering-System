# CAT201 · Food Ordering System

A USM team project built with Java 17, Jakarta Servlets, JSP, JDBC, PostgreSQL and Tomcat 10.1. Customers browse the menu, register, manage a cart and place orders. Administrators maintain the menu and complete or cancel pending orders. The app records orders only. It does not process payments or arrange delivery.

## Database and web hosting

The online database is a dedicated Supabase PostgreSQL project in Ireland. The Java application runs on Tomcat. A hosted Tomcat instance is required for a public website that stays available when a developer's laptop is off. Free Supabase projects can pause after periods of low activity.

The private `cat201` schema contains users, food items, carts, orders and order lines. The server connects as `cat201_app` using the session pooler on port 5432. The application manages login and authorization. The database role has access across customers, so keep its credentials on the server.

## Windows setup for the existing project

The schema and two menu items are already installed. **Do not rerun the schema script on the live project.**

1. Install JDK 17 or newer, Tomcat 10.1 and PostgreSQL client tools. Set `JAVA_HOME` and `CATALINA_HOME`.
2. Run `mvn clean package` or `.\build.ps1` in PowerShell. The script accepts `-Jdk`, `-Tomcat` and `-Driver` paths. It uses the Maven cache or downloads pgJDBC 42.7.15.
3. The database owner runs `.\connect-cat201.ps1 -Initialize` **once**. At the first password prompt enter the CAT201 project database password. Then choose a distinct, random application password, confirm it, and enter that application password in the last prompt. Repeating initialization rotates the application password. The script uses psql 18 by default and accepts `-Psql` and `-Certificate`. It downloads the Supabase CA certificate when missing and verifies the server hostname.
4. On subsequent starts use `.\connect-cat201.ps1` with the application password only. The script checks read access and sets the three environment variables for this PowerShell process. Start Tomcat in the same shell. For a fresh local Tomcat with no existing food deployment, run

```powershell
Copy-Item .\target\food.war "$env:CATALINA_HOME\webapps\food.war"
& "$env:CATALINA_HOME\bin\catalina.bat" run
```

Open [FoodOrder](http://localhost:8080/food/). For an IDE or hosted Tomcat, supply these environment variables through its secure configuration. Never commit passwords. Use HTTPS for remote deployments.

| Variable | Value |
| --- | --- |
| FOOD_DB_URL | `jdbc:postgresql://<session-pooler-host>:5432/postgres?sslmode=verify-full&sslrootcert=<URL-encoded-absolute-CA-path>` |
| FOOD_DB_USER | `cat201_app.<project-ref>` |
| FOOD_DB_PASSWORD | Application role password |

For a separate new project, run `src/main/resources/food_ordering_db.sql` once as the database owner in a fresh PostgreSQL database with permission to create roles. Configure its own hostname, project reference and credentials. The SQL creates a passwordless role that needs an initial password for remote login. It does not copy historical Oracle rows.

## Try the application

1. Register with a unique username, email and a password of 12–128 characters.
2. Sign in by email, add food, review the total and place an order.
3. To create an administrator, verify the registered account's identity as database owner. In the project's SQL editor use the verified email and check that exactly one account is returned.

```sql
UPDATE cat201.users SET account_role='admin'
WHERE email='replace-with-verified-email@example.test'
RETURNING id, username;
```

4. Sign out and sign in on the admin page with the promoted **username** and password. Manage menu items and orders. Items still in a cart cannot be deleted.

## Integration test

Use a fresh disposable **local PostgreSQL cluster** only. Create a database named `cat201_test`, apply the schema above there and assign a test password to the local application role. The test writes users, menu items and orders and temporarily promotes a generated test account. It rejects remote JDBC URLs. Supply `FOOD_DB_PASSWORD`, `FOOD_TEST_OWNER` and `FOOD_TEST_OWNER_PASSWORD` for the local cluster only. After packaging, run in a separate PowerShell session with Tomcat 10.1.50 and the appropriate driver path.

```powershell
$env:FOOD_TEST_DISPOSABLE = 'yes'
$env:FOOD_DB_USER = 'cat201_app'
$env:FOOD_DB_URL = 'jdbc:postgresql://127.0.0.1:5432/cat201_test'
$driver = "$HOME\.m2\repository\org\postgresql\postgresql\42.7.15\postgresql-42.7.15.jar"
$cp = "$env:CATALINA_HOME\lib\*;$env:CATALINA_HOME\bin\tomcat-juli.jar;$driver"
& "$env:JAVA_HOME\bin\javac.exe" --release 17 -cp $cp -d target tests/Flow.java
& "$env:JAVA_HOME\bin\java.exe" -cp "target;$cp" Flow target/food.war
```

The standalone test drives Tomcat's request adapter without an HTTP port. It checks registration, sessions, admin privileges, menu changes, cart ownership, totals, stale checkout, receipts, order transitions and logout. It is separate from the Maven lifecycle.

## Implementation

- `FoodServlet` enforces methods, permissions, CSRF tokens and input rules before rendering the protected JSP.
- `Store` binds SQL parameters and changes cart versions transactionally. Checkout claims the displayed version before reading the cart, saves one order and its line items, then clears the cart in the same transaction.
- `Passwords` uses per-account random salts and PBKDF2-HMAC-SHA256. No default administrator password is included.
- Prices use decimal arithmetic. Receipts retain item names and prices from checkout even if the menu changes.
