FROM postgres:18-trixie

RUN apt-get -y update
RUN apt-get -y install --no-install-recommends \
  ca-certificates \
  curl \
  unzip \
  build-essential \
  postgresql-server-dev-all

ENV PG_SEMVER_VSN=0.41.0

RUN curl -sSLo /tmp/semver.zip \
  https://github.com/theory/pg-semver/releases/download/v${PG_SEMVER_VSN}/semver-${PG_SEMVER_VSN}.zip

RUN unzip /tmp/semver.zip -d /tmp \
  && rm -f /tmp/semver.zip

RUN cd /tmp/semver-${PG_SEMVER_VSN} \
  && make \
  && make install

COPY etc/database/init.sql /docker-entrypoint-initdb.d/10-init-semver.sql
