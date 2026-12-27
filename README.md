# CAT201 · Food Ordering System

A USM team project built with Java 17, Jakarta Servlets, JSP, JDBC, Oracle Database and Tomcat 10.1. Customers browse the menu, register, manage a cart and place orders. Administrators maintain the menu and complete or cancel pending orders. The app records orders only. It does not process payments or arrange delivery.

## Set up Oracle

Use an **empty dedicated schema** with a quota and privileges to create tables, sequences and triggers. Run the following in SQL*Plus from the repository root as the schema owner.

```sql
@src/main/resources/food_ordering_db.sql
```

This one-time script creates five tables and two menu items. It does not migrate legacy MySQL or Oracle data. Keep existing schemas intact and use a separate account for testing. For a deployed app, grant only the necessary application data privileges. Never commit credentials.

Configure these environment variables in the Tomcat process or IntelliJ run configuration, then restart Tomcat.

| Variable | Value |
| --- | --- |
| FOOD_DB_URL | Oracle JDBC URL, e.g. `jdbc:oracle:thin:@//localhost:1521/XEPDB1` for a service or `jdbc:oracle:thin:@localhost:1521:XE` for a SID |
| FOOD_DB_USER | Schema username |
| FOOD_DB_PASSWORD | Schema password |

## Build and run

With a JDK 17 or newer and Maven 3.9, run `mvn clean package`. For an offline Windows build with a cached Oracle JDBC driver, set JAVA_HOME and CATALINA_HOME and run `.\build.ps1`. You can pass explicit paths with `-Jdk`, `-Tomcat` and `-Driver`.

Copy `target/food.war` to Tomcat's `webapps` folder, start Tomcat and open [FoodOrder](http://localhost:8080/food/). Embedded styles and images work offline. Use HTTPS for any non-local deployment.

1. Register with a unique username, email and a password of 12–128 characters.
2. Sign in by email, add food, review the total and place the order.
3. For admin access, register a separate account. Verify its identity as schema owner, then run the following with its actual email. Check that exactly one row changed before committing.

```sql
UPDATE users SET account_role='admin' WHERE email='replace-with-verified-email@example.test';
COMMIT;
```

4. Sign out and use the admin sign-in page with the promoted **username** and password. Add or edit items, select bundled images, and manage orders. Items still in a cart cannot be deleted.

## Test an isolated Oracle deployment

The test **writes users, orders and menu data** and temporarily promotes a generated account. Use a disposable schema initialized with the script above. Configure the three database variables for that test schema in the current shell. Do not use an existing or production database.

With Tomcat 10.1.50, JAVA_HOME and CATALINA_HOME set, run these PowerShell commands after packaging.

```powershell
$env:FOOD_TEST_DISPOSABLE = 'yes'
$driver = "$HOME\.m2\repository\com\oracle\database\jdbc\ojdbc11\23.2.0.0\ojdbc11-23.2.0.0.jar"
$cp = "$env:CATALINA_HOME\lib\*;$env:CATALINA_HOME\bin\tomcat-juli.jar;$driver"
& "$env:JAVA_HOME\bin\javac.exe" --release 17 -cp $cp -d target tests/Flow.java
& "$env:JAVA_HOME\bin\java.exe" -cp "target;$cp" Flow target/food.war
```

The standalone test drives Tomcat's request adapter without an HTTP port. It checks registration, sessions, admin privileges, menu changes, cart ownership, totals, stale checkout, receipts, order transitions and logout. It is separate from the Maven lifecycle. Test accounts and orders remain in the disposable schema.

## Implementation

- `FoodServlet` enforces methods, permissions, CSRF tokens and input rules before rendering the protected JSP.
- `Store` binds SQL parameters and changes cart versions transactionally. Checkout claims the displayed version before reading the cart, saves one order and its line items, then clears the cart in the same transaction.
- `Passwords` uses per-account random salts and PBKDF2-HMAC-SHA256. No default administrator password is included.
- Prices use decimal arithmetic. Receipts retain item names and prices from checkout even if the menu changes.
