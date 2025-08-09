#!/bin/bash

#Установка Vault взята из урока "Блок: HashiCorp Vault. Введение. Практика"
curl -k -O https://nexus/repository/shared-files/ca.crt
sudo mv ca.crt /usr/local/share/ca-certificates/
sudo update-ca-certificates
curl -O https://nexus/repository/shared-files/vault_1.15.4_linux_amd64.zip
sudo apt install unzip
unzip vault_1.15.4_linux_amd64.zip
sudo mv vault /usr/bin
sudo docker run --cap-add=IPC_LOCK -d --name=runner-vault -p 8200:8200 nexus:9001/hashicorp/vault
#Настройка Vault взята из урока "Student Project. Check-In"
vault login -method=ldap username=dbarazenko