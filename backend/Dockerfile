############################
FROM golang:1.23-alpine AS builder

WORKDIR /src

RUN apk add --no-cache git

COPY go.mod go.sum ./

RUN go mod download

COPY . .

RUN CGO_ENABLED=0 \
    GOOS=linux \
    GOARCH=amd64 \
    go build \
    -trimpath \
    -ldflags="-s -w" \
    -o /momo-store \
    ./cmd/api

############################
FROM alpine:3.20

RUN apk --no-cache add ca-certificates tzdata

COPY --from=builder /momo-store /momo-store

EXPOSE 8081

USER 1001:1001

HEALTHCHECK --interval=30s --timeout=3s --retries=3 \
    CMD wget --no-verbose --tries=1 --spider http://localhost:8081/health || exit 1

CMD ["/momo-store"]
