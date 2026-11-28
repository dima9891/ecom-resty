FROM openresty/openresty:alpine-slim

RUN apk add --no-cache luarocks5.1

RUN apk add --no-cache --virtual .build-deps \
      build-base \
      openssl-dev \
      curl \
      luarocks5.1

WORKDIR /app
COPY app/*.rockspec app/luarocks.lock[k] ./
RUN luarocks-5.1 --lua-dir=/usr/local/openresty/luajit build --only-deps
CMD ["lapis", "server", "development"]

EXPOSE 80
