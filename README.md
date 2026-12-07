# LegalCare

A role-based legal consultation web application built with JSP, Java and MySQL (NetBeans / Apache Tomcat project).

Users submit legal enquiries, get assigned to legal associates, book appointments, and pay and track their cases. Several user roles handle the work.

## Roles and pages

The pages live under `web/`:

| Area | Folder | What it covers |
|------|--------|----------------|
| Guest | `Guest/` | Login, user / associate / head associate / information procurement consortium registration |
| Admin | `Admin/` | Dashboard, manage districts, places, categories, sub-categories, types; list users, associates and head associates |
| User | `User/` | Submit enquiries, view responses and assigned associate, book appointments, payment and receipt, view bookings, edit profile |
| Head Associate | `HeadAssociate/` | View and accept enquiries, reply, assign an associate |
| Associate | `Associate/` | Assigned users, requests, appointments, reference cases |
| Information Procurement Consortium | `InformationprocurementConsortium/` | Requests, case sheets, charge sheets, sections and sub-sections, reference cases |

The database schema (`db/schema.sql`) has 21 tables, including enquiries, appointments, bookings, requests, charge sheets, chat, complaints, feedback and the location and category lookups.

## Tech stack

- JSP / Servlet (Java EE 7 web profile), Java 8
- MySQL (`db_legalcare`), accessed with plain JDBC (`src/java/DB/ConnectionClass.java`)
- Apache Tomcat 8, NetBeans 8 project (Ant build)
- Libraries in `lib/`: MySQL Connector/J 5.1.23, Commons FileUpload, Commons IO, JCommon

## Setup

1. Install JDK 8, Apache Tomcat 8 and MySQL.
2. Create the database and load the schema:
   ```sql
   CREATE DATABASE db_legalcare;
   USE db_legalcare;
   SOURCE db/schema.sql;
   ```
3. The schema has no data. Insert an admin row into `tbl_admin` (and some districts, places and categories) before first login.
4. Check the DB settings in `src/java/DB/ConnectionClass.java`. The default is `jdbc:mysql://localhost:3306/db_legalcare` with user `root` and an empty password. Change this for anything beyond local use.
5. Open the project in NetBeans, run it on Tomcat, then open the app root (`index.html`).

## Notes

- This is a college project. Passwords are stored as plain text, and the logic lives mostly in the JSP pages. It is not production-ready.
- Uploaded photos and ID proofs are not included. The folders under `web/Assets/Files/` are kept empty on purpose and are git-ignored.
- The original database dump with real test data is not included.
