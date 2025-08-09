#!/bin/bash

BASHRC_FILE="$HOME/.bashrc"
VAULT_EXPORT="export VAULT_ADDR=http://vault:8200"
if ! grep -qF "$VAULT_EXPORT" "$BASHRC_FILE"; then
  echo "$VAULT_EXPORT" >> "$BASHRC_FILE"
fi

export VAULT_ADDR=http://vault:8200

chmod 777 ./install-docker.sh
chmod 777 ./install-vault.sh

./install-docker.sh
. ./install-vault.sh