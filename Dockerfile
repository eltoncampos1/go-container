FROM alpine:3.20 AS rootfs

RUN apk add --no-cache bash coreutils

RUN mkdir -p /rootfs && \
    cp -a /bin /sbin /lib /usr /etc /rootfs && \
    if [ -d /lib64 ]; then cp -a /lib64 /rootfs; fi

FROM golang:1.25 AS dev

WORKDIR /workspace

COPY --from=rootfs /rootfs /ROOT_FOR_CONTAINER

ENV CGO_ENABLED=0 \
    GO111MODULE=on \
    GOPATH=/go \
    GOMODCACHE=/go/pkg/mod \
    GOCACHE=/workspace/.cache

RUN mkdir -p /workspace/.cache && \
    chmod -R 777 /workspace /go

CMD ["bash"]

