FROM alpine:3.20

WORKDIR /app
COPY app/ /app/

RUN chmod +x /app/run.sh

ENTRYPOINT ["/app/run.sh"]
