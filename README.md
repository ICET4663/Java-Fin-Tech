JavaWeb - Eclipse-imported Java web app

Quick start (development)

Prerequisites
- JDK 11+
- Apache Tomcat 10.x (Tomcat 10 uses Jakarta Servlet API 5)
- Maven 3.6+

1. Build

```powershell
mvn clean package
```

2. Deploy to Tomcat
- Set `TOMCAT_HOME` environment variable to your Tomcat installation path.
- Use the provided VS Code task: `Terminal -> Run Task... -> Copy WAR to Tomcat (requires TOMCAT_HOME env)` or copy `target/*.war` to `%TOMCAT_HOME%\webapps`.

3. Start Tomcat
```powershell
# Start Tomcat normally
%TOMCAT_HOME%\bin\catalina.bat start

# Or start with JPDA for debugging (default port 8000):
%TOMCAT_HOME%\bin\catalina.bat jpda start
```

4. Attach debugger from VS Code
- Run the `Attach to Tomcat (JPDA)` launch config in `.vscode/launch.json`

Database configuration
- Create `src/main/resources/application.properties` or set these environment variables:
  - `DB_URL` (e.g. `jdbc:mysql://localhost:3306/fintech?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC`)
  - `DB_USER`
  - `DB_PASSWORD`

Security notes
- Do not commit production credentials to source control. Use environment variables or secure vaults.

Next improvements you can ask me to implement
- Add unit tests for `UserDAO`
- Add input validation and server-side form checks
- Add session management / login user session
- Containerize with Docker for repeatable local runs
