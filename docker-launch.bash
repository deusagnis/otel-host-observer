#!/bin/bash

docker run --rm -d \
  --name otelcol-observer \
  --network host \
  -v ./unix-docker-config.yml:/etc/otelcol-contrib/config.yaml \
  -v /:/hostfs:ro \
  --pid=host \
  --cgroupns=host \
  --privileged \
  otel/opentelemetry-collector-contrib:latest