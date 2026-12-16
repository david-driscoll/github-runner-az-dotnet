FROM ghcr.io/zitadel/zitadel:v4.22.1@sha256:51439038cac3dfeaf866581875ef38152538cc9068f66eed8066581f303cb228

HEALTHCHECK --interval=30s --timeout=30s --start-period=5s --retries=3 \
    CMD true
ENTRYPOINT ["/app/zitadel", "start-from-init", "--masterkey", "MasterkeyNeedsToHave32Characters", "--tlsMode", "external"]