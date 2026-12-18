#!/usr/bin/env bash

get_profile_agentrinse() {
    cat <<'EOF'
USER root
# Older cached core images may predate Node's shared atomic library.
RUN if ! dpkg-query -W -f='${Status}' libatomic1 2>/dev/null | grep -qx 'install ok installed'; then \
        apt-get update && apt-get install -y --no-install-recommends libatomic1 && rm -rf /var/lib/apt/lists/*; \
    fi
USER claude
RUN bash -c "source /home/claude/.nvm/nvm.sh && npm install -g --engine-strict agentrinse@1.4.0 && agentrinse --version"
# The existing per-slot configuration mount also holds this image's XDG state.
ENV XDG_STATE_HOME=/home/claude/.config/claudebox-state
USER root
EOF
}
