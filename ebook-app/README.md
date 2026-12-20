# Ebooks System – Java Web Project (Servlet + JSP + MySQL)

An online book store with a user side and an admin panel.

## Features
**User:** register / login, browse recent / new / old books, search, view book details, add to cart,
remove from cart, place an order (Cash on Delivery), view my orders, sell old books, delete my old books,
edit profile, help center.

**Admin:** login, dashboard, add books (with cover photo), list all books, edit, delete, view all orders.

## Tech stack
Java 11+, Servlet 4 / JSP 2.3 (Tomcat 9), JSTL 1.2, MySQL 8, JDBC, Bootstrap 4, Maven (WAR).

## Project structure
```
ebook-app
├── pom.xml
├── sql/ebook_app.sql                 # database + tables
└── src/main
    ├── java/com
    │   ├── DB/DBConnect.java         # JDBC connection
    │   ├── entity/                   # User, BookDtls, Cart, BookOrder
    │   ├── DAO/                      # DAO interfaces + JDBC implementations
    │   ├── user/servlet/             # Register, Login, Logout, Cart, RemoveBookCart, Order, AddOldBook, DeleteOldBook, UpdateProfile
    │   ├── admin/servlet/            # AddBooks, EditBooksServlet, DeleteBooksServlet
    │   ├── filter/                   # AdminFilter, UserFilter (access control)
    │   └── util/                     # Html (XSS escape), PasswordUtil (SHA-256), FileUploadUtil
    └── webapp
        ├── all_component/            # allCss, navbar, footer, book_card
        ├── admin/                    # home, add_books, all_books, edit_books, orders, navbar
        ├── book/                     # uploaded book covers
        └── *.jsp                     # user pages
```

## Setup
1. **Database** – run the script in MySQL:
   ```
   mysql -u root -p < sql/ebook_app.sql
   ```
2. **DB credentials** – defaults are `root` / `root` on `localhost:3306/ebook_app`.
   Change them in `DBConnect.java` or set the env variables `DB_URL`, `DB_USER`, `DB_PASS`.
3. **Build**
   ```
   mvn clean package
   ```
   This creates `target/ebook-app.war`.
4. **Run** – copy the WAR into Tomcat 9's `webapps/` folder (or add the project to Eclipse/IntelliJ with a
   Tomcat 9 server) and open `http://localhost:8080/ebook-app/`.

> Tomcat 10+ uses the `jakarta.*` namespace and will not run this project; use Tomcat 9.

## Admin login
Email `admin@gmail.com`, password `admin` (override with env variables `ADMIN_EMAIL` / `ADMIN_PASSWORD`).

## Notes
* Passwords of normal users are stored as SHA-256 hashes.
* Uploaded covers are saved into the deployed app's `book/` folder, so they are lost when the WAR is redeployed
  from scratch. For production, store them in a fixed directory outside the WAR.
