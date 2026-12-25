FROM ev3dev/debian-trixie-cross

RUN sudo apt-get update && \
    DEBIAN_FRONTEND=noninteractive sudo apt-get install --yes --no-install-recommends \
        libev3devkit-dev:armel \
        libgirepository1.0-dev:armel \
        libgudev-1.0-dev:armel \
        netpbm \
        valac
