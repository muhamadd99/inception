# Inception - 42 Project

*This project has been created as part of the 42 curriculum by mbani-ya.*

## Description
The **Inception** project is a foundational exercise in System Administration and virtualization. The goal is to build a complex infrastructure composed of multiple Docker containers, configured manually from scratch using Debian-based Dockerfiles. 

The project replicates a real-world web hosting environment using a **LEMP-like stack** where each component is isolated in its own container. These containers communicate over a private virtual bridge network, ensuring that only the necessary ports are exposed. Security is strictly enforced through the implementation of **TLS (v1.2 or v1.3)** via Nginx.

---

## Project Analysis & Design Choices

### 1. Virtual Machines vs. Docker
Virtual Machines (VMs) virtualize physical hardware, requiring a full Guest OS and a hypervisor, which is resource-heavy. **Docker** virtualizes the Operating System kernel. Containers share the host's kernel while remaining isolated, making them lightweight, faster to start, and easier to scale.

### 2. Secrets vs. Environment Variables
**Environment Variables** (stored in the `.env` file) are used here to configure the database and WordPress setup. While convenient, they can be visible via `docker inspect`. **Secrets** are a more secure alternative used in production environments to encrypt sensitive data, but for the scope of this project, `.env` files are used and excluded from version control for safety.

### 3. Docker Network vs. Host Network
The **Host Network** removes isolation, making container services listen directly on the PC's IP. We use a **User-defined Bridge Network** to create a private infrastructure. This ensures Nginx is the only entry point, while WordPress and MariaDB communicate internally, hidden from the host and external network.

### 4. Docker Volumes vs. Bind Mounts
**Bind Mounts** link a specific path on the host to the container and are dependent on the host's file structure. **Docker Volumes** are managed by Docker itself. They are preferred for persistent data (like our MariaDB database) because they are more performant and isolated from the host's manual file management.

---

## Instructions

### Prerequisites
* A Linux environment (or 42 iMac).
* `docker` and `docker-compose` installed.
* `make` utility.

### Execution
1.  **Configure the Domain:**
    Map the local loopback to your login in the `/etc/hosts` file:
    ```bash
    echo "127.0.0.1 mbani-ya.42.fr" | sudo tee -a /etc/hosts
    ```

2.  **Environment Variables:**
    Ensure a `.env` file exists at the root with the required credentials (`MYSQL_ROOT_PASSWORD`, `MYSQL_USER`, etc.).

3.  **Build and Launch:**
    ```bash
    make up
    ```

4.  **Access:**
    Open your browser and navigate to `https://mbani-ya.42.fr`.

---

## Resources

### Official Documentation
* [Docker Overview](https://docs.docker.com/get-started/overview/)
* [Docker Compose Specification](https://docs.docker.com/compose/compose-file/)
* [Nginx Documentation](https://nginx.org/en/docs/)
* [MariaDB Knowledge Base](https://mariadb.com/kb/en/documentation/)
* [WP-CLI Commands](https://developer.wordpress.org/cli/commands/)

### Technical References
* [TLS v1.2 vs v1.3 Security](https://www.cloudflare.com/learning/ssl/why-use-tls-1.3/)
* [Understanding Docker Bridge Networking](https://docs.docker.com/network/drivers/bridge/)
* [PHP-FPM Configuration Guide](https://www.php.net/manual/en/install.fpm.configuration.php)

### AI Usage Disclosure
**Tool used:** Gemini (Google AI)
* **Tasks:**
    * **Architecture:** Clarified the difference between `EXPOSE` (internal) and `ports` (external mapping).
    * **Networking:** Explained the security benefits of Bridge Networks over Host Networks and the legacy nature of `--link`.
    * **Process Management:** Assisted in implementing the `exec` command in `setup.sh` to avoid using `tail -f`, ensuring the service runs as PID 1.
    * **Documentation:** Provided the structure and technical comparisons for this README.

---