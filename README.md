# Warung Selera Jalanan (52224224333) — DevOps Docker Practical Test

**Module:** IIB32303 DevOps Essential (UniKL MIIT)  
**Student Name:** Muhammad Mustaqim Bin Mukhtar  
**Student ID:** 52224224333  
**Lecturer:** Sir Mohamed Kamarul Zaman Mohd Zaiedi  

## Overview
Containerised ordering storefront, freezer temperature monitor, and delivery tracking system built using Docker, Docker Hub, Eclipse Mosquitto MQTT, Docker Compose, and Google Sites backed by a Cloudflare Quick Tunnel.

## Links
- **Google Site:** https://sites.google.com/view/warungselerajalanan52224224333
- **Docker Hub (`web`):** https://hub.docker.com/r/mustaqim711/stall-web (`1.0.0`, `1.1.0`, `latest`)
- **Docker Hub (`fridge-sim`):** https://hub.docker.com/r/mustaqim711/fridge-sim (`1.0.0`)
- **Docker Hub (`delivery-sim`):** https://hub.docker.com/r/mustaqim711/delivery-sim (`1.0.0`)

## Quick Start
1. Copy `.env.example` to `.env` and fill in your own `MQTT_PASS`.
2. Create `mosquitto/passwd` locally with `mosquitto_passwd` for `stall_user`.
3. Run the stack:
   ```powershell
   docker compose up -d
   docker compose ps
