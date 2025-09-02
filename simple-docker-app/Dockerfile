FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
 && apt-get install -y --no-install-recommends curl vim ca-certificates \
 && rm -rf /var/lib/apt/lists/*

COPY hello.sh /usr/local/bin/hello.sh

RUN useradd -ms /bin/bash dockeruser

USER dockeruser

WORKDIR /home/dockeruser

ENV APP_ENV=development

EXPOSE 8080

VOLUME [ "/app/data" ]

CMD [ "bash", "/usr/local/bin/hello.sh" ]
