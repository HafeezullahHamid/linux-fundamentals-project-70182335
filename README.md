# Portfolio on AWS EC2
A four page portfolio served by nginx in Docker on a hardened Ubuntu server.

## Build and run
    docker build -t mysite:1.0 .
    docker run -d --name portfolio --restart unless-stopped -p 80:80 mysite:1.0

## Deploy on EC2
    sudo apt update && sudo apt install -y docker.io git curl
    sudo systemctl enable --now docker
    sudo usermod -aG docker ubuntu   # log in again
    git clone https://github.com/HafeezullahHamid/linux-fundamentals-project-70182335.git ~/portfolio && cd ~/portfolio
    chmod 750 scripts/*.sh && ./scripts/deploy.sh 1.0

## Hardening
Automatic updates, key-only SSH without root login, UFW, only ports 22 and 80, unused services disabled, login monitoring, least privilege, Lynis audit.
