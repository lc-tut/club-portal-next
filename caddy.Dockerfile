# Caddyを非rootで動かすためのイメージ
# 証明書などを置く/dataと/configを、動かすユーザーの持ち物にしておく
FROM caddy:2.11.9-alpine@sha256:003a97808e781aa9f7e75cc2f43d34d461099031faf5e20faefb9f61126836f0
RUN mkdir -p /data /config && chown -R 1000:1000 /data /config
COPY Caddyfile /etc/caddy/Caddyfile
USER 1000:1000
