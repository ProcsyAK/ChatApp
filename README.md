# 📩 MyChatApp

**MyChatApp** is a one-to-one web chat application built with **Spring Boot 3**.  
It provides real-time private messaging with secure authentication, message persistence, and a clean Thymeleaf-based UI.  

---

## 🚀 Features
- 🔐 **User Authentication** — register & login (Spring Security)  
- 💬 **Real-time Messaging** — WebSocket + STOMP with SockJS fallback  
- 🗄 **Persistence** — MySQL + Spring Data JPA (Hibernate)  
- 🎨 **UI** — Thymeleaf templates (chat, login, registration)  
- 🌐 **REST API** — fetch historical chat messages  

---

## 🛠 Tech Stack
- **Java 24**  
- **Spring Boot 3.5.5** (Web, WebSocket, Security, JPA)  
- **Thymeleaf** (server-side rendering)  
- **MySQL** (with Connector/J)  
- **Maven** (build & dependency management)  

---

## 📂 Repository Layout
pom.xml
src/main/java/com/ProcsyAK/MyChatApp/ # Controllers, services, models, config
src/main/resources/application.properties
src/main/resources/templates/ # index.html, login.html, register.html
src/main/resources/static/sql-script/ # SQLScript.txt

yaml
Copy code

---

## ⚙️ Setup

### Prerequisites
- Java 24 (`java -version`)  
- Maven 3.6+ (`mvn -v`)  
- MySQL or MariaDB  

### Database
Create the database:
```sql
CREATE DATABASE mychatapp;
Update DB credentials in application.properties:

properties
Copy code
spring.datasource.url=jdbc:mysql://localhost:3306/yourdb?allowPublicKeyRetrieval=true&useSSL=false
spring.datasource.username=root
spring.datasource.password=
spring.jpa.hibernate.ddl-auto=update
Hibernate will handle schema updates automatically on startup.

▶️ Run the App
Development mode
bash
Copy code
mvn spring-boot:run
Build & run jar
bash
Copy code
mvn clean package
java -jar target/mychatapp-0.0.1-SNAPSHOT.jar
Visit 👉 http://localhost:8080

🔗 Application Endpoints
Web Pages
/ — Chat UI (requires login)

/login — Login page

/register — Registration page



Message Mappings

/app/user.addUser → new user joins

/app/chat → send a message

/app/user.disconnectUser → user leaves

Subscriptions

/user/{username}/queue/messages → private messages

/user/public → public notifications

Client Example (stomp.js):

js
Copy code
const socket = new SockJS('/ws');
const stompClient = Stomp.over(socket);

stompClient.connect({}, () => {
  stompClient.subscribe(`/user/${username}/queue/messages`, onMessageReceived);
  stompClient.send("/app/user.addUser", {}, JSON.stringify({ username, status: 'ONLINE' }));
});

🔒 Security
Configured via SecurityConfig.java

Requires user registration/login before accessing chat

Can be extended with JWT/OAuth for APIs

🗃 Domain Model
Entities: Account, ChatRoom, Message, Notification, Status

Services: AccountService, MessageService, ChatRoomService

Controllers:

AccountController → account mgmt + STOMP events

ChatController → messages + REST endpoints

🧑‍💻 Development Notes
Change DB credentials in application.properties if needed

Use spring.jpa.hibernate.ddl-auto=update for dev only — switch to Flyway/Liquibase in prod

Lombok is excluded from packaged jar — enable Lombok plugin in IDE

Debug WS by checking browser console → Network → WS



bash
Copy code
mvn spring-boot:run -Dspring-boot.run.arguments="--server.port=9090"
🛠 Troubleshooting
DB connection fails → Check credentials & DB existence

WebSocket issues → Verify /ws endpoint & stomp.js loading

Login fails → Check logs for security errors

Port already used → Start app on another port



📌 Key Files
Main class → ChatappApplication.java

WebSocket config → WebSocketConfig.java

Security config → SecurityConfig.java

Templates → /resources/templates/

SQL init → /resources/static/sql-script/SQLScript.txt

