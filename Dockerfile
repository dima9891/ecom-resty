FROM openresty/openresty:alpine-slim AS builder

WORKDIR /app
COPY app/*.rockspec app/luarocks.lock[k] ./

RUN apk add --no-cache --virtual .build-deps \
     build-base \
     openssl-dev \
     curl \
     luarocks5.1 \
     sqlite-dev

RUN luarocks-5.1 --lua-dir=/usr/local/openresty/luajit build --only-deps

FROM openresty/openresty:alpine-slim AS runtime

RUN apk add --no-cache sqlite-libs

COPY --from=builder /usr/local/share/lua/5.1/ /usr/local/share/lua/5.1/
COPY --from=builder /usr/local/lib/lua/5.1/ /usr/local/lib/lua/5.1/
COPY --from=builder /usr/local/lib/luarocks/rocks-5.1/ /usr/local/lib/luarocks/rocks-5.1/
COPY --from=builder /usr/local/bin/lapis /usr/local/bin/lapis

WORKDIR /app

CMD ["lapis", "server", "development"]

EXPOSE 80
