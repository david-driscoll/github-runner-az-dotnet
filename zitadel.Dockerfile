FROM ghcr.io/zitadel/zitadel:v4.21.0@sha256:07029b6b0690a089f4f518f6c0ef8a9b9ec30045a2514af139de4170e7b933c4

HEALTHCHECK --interval=30s --timeout=30s --start-period=5s --retries=3 \
    CMD true
ENTRYPOINT ["/app/zitadel", "start-from-init", "--masterkey", "MasterkeyNeedsToHave32Characters", "--tlsMode", "external"]