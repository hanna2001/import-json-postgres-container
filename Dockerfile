FROM postgres
RUN apt-get update && apt-get install -y jq
COPY ./ /docker-entrypoint-initdb.d/