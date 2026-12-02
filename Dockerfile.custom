# Dockerfile for colaya.pu.gy mail server
# Based on docker-mailserver official image
FROM ghcr.io/docker-mailserver/docker-mailserver:latest

# Pre-create mail account on first boot via custom entrypoint
COPY docker/entrypoint-mail.sh /usr/local/bin/entrypoint-mail.sh
RUN chmod +x /usr/local/bin/entrypoint-mail.sh

# Override entrypoint to run account setup first
ENTRYPOINT ["/usr/local/bin/entrypoint-mail.sh"]
