#!/bin/bash
MODO="$1"; [[ -z "$MODO" ]] && { echo "Uso: $0 [trabajo|rebelde]"; exit 1; }
if [[ "$MODO" == "trabajo" ]]; then export HOME="$HOME/trabajo"; firefox --new-instance
elif [[ "$MODO" == "rebelde" ]]; then export HOME="$HOME/rebelde"; firefox --new-instance; fi
