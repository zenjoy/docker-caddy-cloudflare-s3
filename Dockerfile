FROM caddy:2.11.9-builder AS builder
# The last five --with lines are not plugins: they raise transitive Go deps
# to their latest (patched) releases before Caddy itself bumps them. xcaddy
# imports every --with path, so each names a package Caddy already links.
RUN xcaddy build \
  --with github.com/caddy-dns/cloudflare \
  --with github.com/ss098/certmagic-s3 \
  --with golang.org/x/net/http2@latest \
  --with golang.org/x/crypto/ocsp@latest \
  --with github.com/klauspost/compress/zstd@latest \
  --with go.opentelemetry.io/otel/sdk/trace@latest \
  --with go.opentelemetry.io/otel/sdk/log@latest

FROM caddy:2.11.9-alpine
COPY --from=builder /usr/bin/caddy /usr/bin/caddy
RUN apk upgrade --no-cache
