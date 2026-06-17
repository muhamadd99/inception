# Developer Documentation - Inception

This document is intended for developers who wish to build, debug, or modify the mbani-ya Inception infrastructure.

## 1. Environment Setup
### Prerequisites
* **System:** Debian-based (Bookworm) Linux or 42 iMac.
* **Tools:** Docker Engine, Docker Compose, and GNU Make.
* **Domain Mapping:** You must map the domain to your local machine:
    ```bash
    echo "127.0.0.1 mbani-ya.42.fr" | sudo tee -a /etc/hosts
    ```

### Secrets & Configuration
Before building, create a `.env` file in the root directory. This file must contain the variables required by the MariaDB and WordPress containers (e.g., `MYSQL_USER`, `MYSQL_PASSWORD`, `WP_ADMIN_USER`).

## 2. Build and Launch
The project is managed through a **Makefile** which wraps Docker Compose commands:
* `make up`: Builds the images and starts the containers.
* `make clean`: Stops containers and removes the network.
* `make fclean`: Removes containers, networks, and **all persistent volumes**.

## 3. Useful Developer Commands
* **Check Logs:** `docker-compose logs -f [service_name]` (e.g., `mariadb`).
* **Shell Access:** `docker exec -it [container_name] /bin/bash`.
* **Inspect Network:** `docker network inspect inception_network`.
* **Database Check:** `docker exec -it mariadb mariadb -u root -p`.

## 4. Data Persistence & Storage
Data is persisted using **Docker Volumes** mapped to the host's physical storage to prevent data loss when containers are deleted.

* **Database Files:** Stored on the host at `/home/mbani-ya/data/mariadb`.
* **WordPress Files:** Stored on the host at `/home/mbani-ya/data/wordpress`.

Inside the containers, these are mounted to `/var/lib/mysql` and `/var/www/wordpress` respectively.