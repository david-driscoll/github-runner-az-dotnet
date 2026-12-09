FROM ghcr.io/zitadel/zitadel:v4.22.0@sha256:03f2e7d52ca60eee277cc8938b2fe65c4d72c19fe86fa9bfc43710e92939d322

HEALTHCHECK --interval=30s --timeout=30s --start-period=5s --retries=3 \
    CMD true
ENTRYPOINT ["/app/zitadel", "start-from-init", "--masterkey", "MasterkeyNeedsToHave32Characters", "--tlsMode", "external"]