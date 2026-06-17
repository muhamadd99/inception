# User Documentation - Inception

This document provides a simple guide for users and administrators to interact with the mbani-ya Inception infrastructure.

## 1. Services Provided
The stack provides a secure, self-hosted WordPress website powered by:
* **Nginx:** A high-performance web server acting as a secure gateway (HTTPS).
* **WordPress:** The world's most popular Content Management System (CMS).
* **MariaDB:** A robust relational database that stores all website content and user data.

## 2. Managing the Project
You can control the entire infrastructure using the following commands from the project root:

* **Start the services:** `make up` (Runs containers in the background).
* **Stop the services:** `make down` (Stops and removes containers but keeps data safe).
* **Restart the services:** `make re` (Rebuilds and restarts everything).

## 3. Accessing the Website
To view the website and its administration panel:

1.  **URL:** Go to `https://mbani-ya.42.fr` in your web browser.
2.  **Admin Panel:** Access the dashboard at `https://mbani-ya.42.fr/wp-admin`.
3.  **Security Warning:** Because we use self-signed SSL certificates, you must click "Advanced" and "Proceed" when your browser shows a security warning.

## 4. Credentials Management
All sensitive information is managed via the `.env` file located at the root of the project. This includes:
* **Database Root Password**
* **WordPress Admin Username/Password**
* **WordPress Regular User Credentials**

*Note: For security, the `.env` file is never shared or pushed to public repositories.*

## 5. Service Status Check
To verify that all services are healthy and running, use:
```bash
docker ps