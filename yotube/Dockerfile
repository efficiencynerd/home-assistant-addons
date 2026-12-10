# Home Assistant passes the add-on version from config.yaml as BUILD_VERSION,
# so the add-on always wraps the Yotube release with the same version number.
ARG BUILD_VERSION=0.2.0
FROM ghcr.io/efficiencynerd/yotube:${BUILD_VERSION}

USER root
COPY --chmod=755 run.sh /usr/local/bin/run.sh
COPY --chmod=644 options_env.py /usr/local/lib/options_env.py
ENTRYPOINT ["/usr/local/bin/run.sh"]
