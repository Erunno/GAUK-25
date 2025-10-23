FROM leplusorg/latex

USER root

# install git

RUN apk update && \
    apk add git

# install python

RUN apk update && \
    apk add --no-cache git python3 py3-pip build-base freetype-dev libpng-dev

RUN apk add --no-cache build-base python3-dev musl-dev freetype-dev libpng-dev pkgconfig
RUN python3 -m pip install --upgrade pip setuptools wheel --break-system-packages
RUN python3 -m pip install --no-cache-dir matplotlib pandas numpy --break-system-packages