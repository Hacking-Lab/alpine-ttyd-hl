# alpine-ttyd-hl
Alpine Docker image with ttyd for Hacking-Lab challenges.

This image pins the multi-architecture digest of `hackinglab/alpine-base-hl:latest`
and uses these base features.

* s6-overlay startup handling
* dynamic Hacking-Lab user creation
* optional root and user passwords from environment variables
* dynamic CTF flag handling from environment variables or `/goldnugget/*.gn`

## Usage

```bash
docker compose up --build
```

The default compose file exposes ttyd on http://localhost:7681 and creates a
`hacker` user with the password `compass`. This Linux password does not
protect the web terminal. Keep it local or require authentication at a proxy.

## Configuration

You can configure the challenge user with these environment variables:

* `HL_USER_USERNAME=hacker`
* `HL_USER_PASSWORD=compass`
* `HL_ROOT_PASSWORD=change-me`
* `GOLDNUGGET=FLAG{myflag}`

## Build

```bash
docker build -t hackinglab/alpine-ttyd-hl:3.2 .
```

To build ttyd from a specific upstream branch, tag, or commit:

```bash
docker build --build-arg TTYD_REF=1.7.7 -t hackinglab/alpine-ttyd-hl:3.2 .
```

For multi-architecture releases:

```bash
./build-multi-arch.sh 3.2
```

## Updates

Update the base digest and [ttyd](https://github.com/tsl0922/ttyd) commit
in the Dockerfile to adopt newer upstream revisions. Build with
`docker build --pull --no-cache .` to refresh Alpine packages.
Keep `libwebsockets-evlib_uv` installed for ttyd's libuv event loop.
