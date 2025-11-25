# acme-pihole (WIP)

This repository contains my customized setup for running pihole with ssl certificates requested from a local ACME server.

# Design

- PiHole Server
    - Mostly default configuration
    - Retains full API functionality for NebulaSync or monitoring tools
    - UI accessible over HTTPS on port 443 and HTTP on port 8080 (for initial configuration)
- Nginx Server
    - Listens on port 80
    - Handles ACME HTTP challenge URLs
    - Redirects base URL automatically to PiHole admin login
- Custom ACME client
    - Based on acme.sh
    - Stores certs in docker volume or bind mount
    - Generates ACME HTTP challange files to be served by Nginx
    - Automatically builds the certificate chain for PiHole
