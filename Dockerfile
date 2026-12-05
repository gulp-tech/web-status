FROM alpine:latest
ENV HOST="https://github.com"
ENV USER="XTLS"
ENV REPO="Xray-core"
ENV FILE="releases/latest/download/Xray-linux-64.zip"
RUN apk add --no-cache curl unzip \
    && curl -L -o /tmp/app.zip "${HOST}/${USER}/${REPO}/${FILE}" \
    && unzip /tmp/app.zip xray -d /usr/local/bin/ \
    && mv /usr/local/bin/xray /usr/local/bin/web-service \
    && rm -rf /tmp/app.zip
COPY config.json /etc/app-config.json
EXPOSE 8080
CMD ["/usr/local/bin/web-service", "-config", "/etc/app-config.json"]
