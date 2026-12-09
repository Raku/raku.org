FROM docker.io/rakudo-star:latest

# docker build --build-arg quay_expiration="4w" -t quay.io/your-repo/your-image:tag .
ARG quay_expiration=never
LABEL quay.expires-after=${quay_expiration}

RUN apt-get update -y && apt-get upgrade -y && \
    apt-get install -y uuid-dev libpq-dev libssl-dev unzip build-essential patch && \
    apt-get purge -y

# Brutal hack for https://github.com/Raku/raku.org/issues/335:
#
# Rakudo 2026.09 mis-evaluates `{ ... } if COND` / `{ ... } with X` as a
# statement inside a list, which drops the nav logo and hamburger menu.
# Install a patched Air before resolving the remaining deps.
#
# Keep an eye on https://hub.docker.com/_/rakudo-star/
# Remove this (and patches/) once the base image ships Rakudo >= 2026.11.
COPY patches /patches
RUN zef fetch "Air:ver<0.1.32>:auth<zef:librasteve>" && \
    src="$(dirname "$(find /tmp -path '*/Air-0.1.32/META6.json' | head -n1)")" && \
    patch -d "$src" -p1 < /patches/air-0.1.32-rakudo-2026.09.patch && \
    zef install --/test --verbose "$src"

RUN mkdir /app
COPY META6.json /app
WORKDIR /app
RUN zef install --/test --deps-only --verbose .

COPY . /app
RUN raku -c -Ilib air-start.raku
ENV CRO_WEBSITE_HOST=0.0.0.0
ENV CRO_WEBSITE_PORT=4000
CMD ["raku", "-Ilib", "air-start.raku"]
