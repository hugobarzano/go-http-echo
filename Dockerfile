FROM --platform=$TARGETPLATFORM alpine:3
LABEL version=0.0.12

ARG TARGETARCH
ARG TARGETOS=linux

# OCI label build args
ARG LABEL_CREATED
ARG LABEL_REVISION
ARG LABEL_SOURCE
ARG LABEL_VERSION
ARG LABEL_BASE_NAME="alpine:3"
ARG LABEL_BASE_DIGEST
ARG LABEL_DESCRIPTION="Vonage Identity and Access Management (VIAM) - go-http-echo"
ARG LABEL_URL
ARG LABEL_DOCUMENTATION

# OCI labels - MUST
LABEL org.opencontainers.image.created="${LABEL_CREATED}" \
      org.opencontainers.image.authors="viam.group@vonage.com" \
      com.vonage.orgdata.id="vam" \
      org.opencontainers.image.title="go-http-echo" \
      org.opencontainers.image.revision="${LABEL_REVISION}" \
      org.opencontainers.image.source="${LABEL_SOURCE}" \
      org.opencontainers.image.base.name="${LABEL_BASE_NAME}" \
      org.opencontainers.image.base.digest="${LABEL_BASE_DIGEST}" \
      org.opencontainers.image.description="${LABEL_DESCRIPTION}" \
      org.opencontainers.image.version="${LABEL_VERSION}" \
      org.opencontainers.image.url="${LABEL_URL}" \
      org.opencontainers.image.documentation="${LABEL_DOCUMENTATION}" \
      org.opencontainers.image.vendor="Vonage"

RUN apk upgrade --no-cache
WORKDIR /go/bin
COPY ./output/${TARGETOS}.${TARGETARCH}/go-http-echo* ./go-http-echo
COPY ./default_html.tmpl .

CMD ./go-http-echo
