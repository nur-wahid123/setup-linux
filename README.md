# Development Environment Setup

This project comes with two scripts to help set up your development environment on Ubuntu-based systems: `setup.sh` for initial setup, and `after-reboot.sh` for starting services after reboot.

---

## 1. `setup.sh`

This script installs and configures essential tools and software needed for development. It requires `sudo` permissions.

### Installs:

- Cursor IDE
- DBeaver CE
- Google Chrome
- Insomnia
- Zsh (and sets it as your default shell)
- Git
- Node Version Manager (nvm), Node.js (v20), and pnpm
- Docker and Docker Compose plugins
- Zsh plugins: [`zsh-autosuggestions`](https://github.com/zsh-users/zsh-autosuggestions) and [`zsh-syntax-highlighting`](https://github.com/zsh-users/zsh-syntax-highlighting)

### Actions:

- Changes your shell to Zsh
- Backs up existing shell configuration files
- Sets Zsh as the default shell for the terminal emulator
- Sets up Docker repository and installs Docker CE
- Adds your user to the `docker` group
- Reboots the system at the end

**Usage:**
```sh
chmod +x setup.sh
./setup.sh
```
> **Note:** The script will automatically reboot your machine at the end to apply shell and Docker changes.

---

## 2. `after-reboot.sh`

Once your system reboots, run this script to initialize and start required Docker containers for your development environment.

### Starts:

- PostgreSQL (`psql`): Persistent on `pgdata` volume, exposes port 5432
- MinIO: S3-compatible object storage, Console UI on port 9001, main service on 9000
- Redis: In-memory data store, exposes port 6379

**Usage:**
```sh
chmod +x after-reboot.sh
./after-reboot.sh
```

---

## Quick Start

1. **Run initial setup (with sudo):**
    ```sh
    ./setup.sh
    ```
   (Machine will reboot at the end.)

2. **After reboot, start dev containers:**
    ```sh
    ./after-reboot.sh
    ```

---

## Notes

- Custom shell and Docker configuration will apply after the reboot.
- Check that Docker is running and your user is in the `docker` group (`groups` command).

---

## Requirements

- Ubuntu 20.04 or higher
- Sudo privileges

---

Happy coding!
