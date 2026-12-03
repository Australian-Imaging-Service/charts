#!/bin/bash
if [[ ! -d ./etc ]]; then
  /opt/artemis/bin/artemis create \
    --user=$(ARTEMIS_USER) \
    --password=$(ARTEMIS_PASSWORD) \
    --silent \
    --require-login \
    --http-host=[::] \
    --relax-jolokia \
    .
fi
if [[ -d ./etc-override ]]; then
  files=(./etc-override/*)
  (( ${#files[@]} )) && cp -v "${files[@]}" ./etc/
fi
sed -i'' 's|tcp://0\.0\.0\.0|tcp://[::]|' ./etc/*
