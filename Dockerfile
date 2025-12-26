FROM golang:alpine AS builder
WORKDIR /usr/src/app
COPY hello.go .
# As flags -s -w são essenciais aqui
RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-s -w" -o hello hello.go

FROM scratch
WORKDIR /
# Copie APENAS o arquivo 'hello', não a pasta toda
COPY --from=builder /usr/src/app/hello .
CMD ["./hello"]