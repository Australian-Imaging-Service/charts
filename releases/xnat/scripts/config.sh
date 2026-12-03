#!/bin/bash
shopt -s nullglob
PGJDBCURI="jdbc:postgresql://${PGHOST}:${PGPORT}/${PGDATABASE}"
export PGJDBCURI
# Popluate and merge Secrets for config
for f in /k8s_config/*; do
  [[ -f "$f" ]] || continue
  file="$(basename ${f})"
  envsubst < "${f}" > "/data/xnat/home/config/${file}"
done
# Popluate and merge Secrets for plugins and auth plugins
mkdir -p /data/xnat/home/config/auth
for f in /k8s_plugins/*; do
  [[ -f "$f" ]] || continue
  file="$(basename ${f})"
  DEST="/data/xnat/home/plugins"
  grep -q '^auth.method=' "${f}" && \
    DEST="/data/xnat/home/config/auth"
  envsubst < "${f}" > "${DEST}/${file}"
done
# WORKAROUND create fileSore paths
mkdir -p "${FILESTORE[@]}"
echo "Wait for postgresql database ($PGJDBCURI)..."
which pg_isready &>/dev/null && \
  until pg_isready --quiet; do sleep 1; done
if [[ ! -z $(AMQBROKERURL) ]]; then
  echo "Wait for ActiveMQ broker ($AMQBROKERURL)..."
  amq_hostport="${AMQBROKERURL#*://}"
  amq_host="${amq_hostport%:*}"
  amq_port="${amq_hostport#*:}"
  until nc -z -w 2 $amq_host $amq_port; do sleep 1; done
fi
echo "Complete."

