FROM ghcr.io/dockhippie/golang:1.27@sha256:af75fcea54f4c71dc79f4095bc546acd1f03f47201453e28c979b77f622c8a45 AS build

# renovate: datasource=github-tags depName=minio/mc
ENV MC_VERSION=RELEASE.2025-04-16T18-13-26Z

RUN git clone -b ${MC_VERSION} https://github.com/minio/mc.git /srv/app/src && \
  cd /srv/app/src && \
  GO111MODULE=on go install -ldflags "$(go run buildscripts/gen-ldflags.go)"

FROM ghcr.io/dockhippie/alpine:3.25@sha256:e466a0b41f71fa1c8007a84cf8192dff1f138ff9bf2fd44cf8b23eea1acce38c
ENTRYPOINT [""]

RUN apk update && \
  apk upgrade && \
  rm -rf /var/cache/apk/*

COPY --from=build /srv/app/bin/mc /usr/bin/
