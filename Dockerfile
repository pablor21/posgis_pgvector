FROM pablor21/postgis:1.0.0

LABEL maintainer="Pablo Ramirez <hello@pramirez.dev>"
LABEL description="Docker image with PostGIS and pgvector extensions for PostgreSQL."
LABEL version="1.0.0"


# Install pgvector
RUN apk add --no-cache --virtual .build-deps \
    git \
    build-base \
    clang19 \
    llvm19 \
    && git clone --branch v0.8.1 https://github.com/pgvector/pgvector.git \
    && cd pgvector \
    && make \
    && make install \
    && cd .. \
    && rm -rf pgvector \
    && apk del .build-deps

# Clean up
RUN rm -rf /var/lib/apt/lists/*