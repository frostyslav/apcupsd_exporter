# Build app
FROM golang:1.23-alpine AS build
WORKDIR /app
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -o apcupsd-exporter ./cmd/apcupsd_exporter

# Final image
FROM alpine:edge
WORKDIR /app
COPY --from=build /app/apcupsd-exporter .
RUN apk --no-cache add ca-certificates tzdata
EXPOSE 9162
ENTRYPOINT ["/app/apcupsd-exporter"]
