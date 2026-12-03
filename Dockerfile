FROM hackinglab/alpine-base-hl:latest@sha256:cb19da6ac69c4d43068cb11b1d33b2d0831cf2f1bb833faf44565f2db5cc5aef
LABEL maintainer="Ivan Buetler <ivan.buetler@hacking-lab.com>"

ARG TTYD_REPO=https://github.com/tsl0922/ttyd.git
ARG TTYD_REF=2922cb89f518bae4d0fcf4d757a7419638fc71fc

RUN set -eux; \
    apk upgrade --no-cache; \
    apk add --no-cache \
        alpine-sdk \
        cmake \
        git \
        json-c-dev \
        libuv-dev \
        libwebsockets-dev \
        libwebsockets-evlib_uv \
        openssl-dev \
        zlib-dev; \
    git init /ttyd; \
    git -C /ttyd fetch --depth=1 "$TTYD_REPO" "${TTYD_REF:-HEAD}"; \
    git -C /ttyd checkout --detach FETCH_HEAD

RUN set -eux; \
    cmake -S /ttyd -B /ttyd/build; \
    cmake --build /ttyd/build; \
    cmake --install /ttyd/build; \
    rm -rf /ttyd

COPY root /

EXPOSE 7681
