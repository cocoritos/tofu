ARG TOFU_VERSION

FROM node:jod-alpine3.22

ARG TOFU_VERSION

# Install base packages
RUN set -ex; \
    apk add --no-cache apache2-utils; \
    apk add --no-cache curl; \
    apk add --no-cache git; \
    apk add --no-cache jq; \
    apk add --no-cache openssh;

# Install services
RUN set -ex; \
    # set ARCH dynamically
    case "$(uname -m)" in \
        aarch64) ARCH=arm64 ;; \
        x86_64) ARCH=amd64 ;; \
        *) echo "Unsupported architecture"; exit 1 ;; \
    esac; \
    echo "Building for architecture: $ARCH"; \
    # tofu
    wget -q https://github.com/opentofu/opentofu/releases/download/v${TOFU_VERSION}/tofu_${TOFU_VERSION}_${ARCH}.apk -P /tmp/; \
    apk add --allow-untrusted --no-cache /tmp/tofu_${TOFU_VERSION}_${ARCH}.apk; \
    # cleaning
    rm -rf /tmp/*;
