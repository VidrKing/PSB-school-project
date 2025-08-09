#!/bin/bash

BASHRC_FILE="$HOME/.bashrc"
VAULT_EXPORT="export VAULT_ADDR=http://vault:8200"
if ! grep -qF "$VAULT_EXPORT" "$BASHRC_FILE"; then
  echo "$VAULT_EXPORT" >> "$BASHRC_FILE"
  bash $VAULT_EXPORT
fi

chmod 777 ./install-docker.sh
chmod 777 ./install-vault.sh
chmod 777 ./install-runners.sh
chmod 777 ./ssh-key.sh

./install-docker.sh
. ./install-vault.sh
./install-runners.sh
./ssh-key.sh