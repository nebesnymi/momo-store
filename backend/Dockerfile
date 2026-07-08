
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
FROM gcr.io/distroless/static-debian12

COPY --from=builder /momo-store /momo-store

EXPOSE 8081

USER nonroot:nonroot

ENTRYPOINT ["/momo-store"]
