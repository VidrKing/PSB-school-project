#!/bin/bash



#!!! SERVER_DOMAIN_NAME - переменная, значение которой уже должно быть перед запуском скрипта !!!
#!!! SERVER_DOMAIN_NAME или доменное имя сервера, или его ip
#!!! VAULT_SSH_KEY_PROJ_PATH - переменная, значение которой уже должно быть перед запуском скрипта !!!
#!!! Считается, что SSH между st и r уже налажен !!!
echo $SERVER_DOMAIN_NAME
echo $VAULT_SSH_KEY_PROJ_PATH


#Переходим в директорию скрипта
TERR_DIR=$(dirname $(readlink -f "$0"))
echo $TERR_DIR
NOW_PWD=$(pwd)
cd $TERR_DIR



#Понял, что st05 ещё и доменное имя хоста. А значит можно не выявлять ip (все закомментированные наработки убрал, так как занимали много места)
SERVER_DOMAIN_NAME_IP=$SERVER_DOMAIN_NAME



#Запоминаем путь до важных директорий
#За основу взят код из файла psb_school_ansible_prac_2.sh
#Считается, что директория с ролями называется roles и такая папка лишь одна
#Считается, что директория inventory в проекте лишь одна
ANSIBLE_DIR_ROLES="roles"
ANSIBLE_PATH_ROLES=$(find . -type d -name "$ANSIBLE_DIR_ROLES" -print)
ANSIBLE_DIR_INV="inventory"
ANSIBLE_DIR_INV_PATH=$(find . -type d -name "$ANSIBLE_DIR_INV" -print)
ANSIBLE_FILE_HOSTS="hosts.cfg"
ANSIBLE_PATH_INV="$ANSIBLE_DIR_INV_PATH/$ANSIBLE_FILE_HOSTS"



#Cоздаём ansible.cfg
#За основу взят код из файла psb_school_ansible_prac_2.sh
#Считается, что в месте, где лежит скрипт, будет находится ansible.cfg, который и будет создавать скрипт
ANSIBLE_FILE_CFG="ansible.cfg"
ANSIBLE_FILE_CFG_PATH="$(pwd)/$ANSIBLE_FILE_CFG"
echo "[defaults]
#Created with Bash
host_key_checking = false
become = true
roles_path = $ANSIBLE_PATH_ROLES
inventory = $ANSIBLE_PATH_INV
" > $ANSIBLE_FILE_CFG_PATH



#Настраиваем Ansible
#За основу взят код из файла psb_school_ansible_prac_2.sh
ANSIBLE_HOSTS_FAM_NGINX="nginx"
ANSIBLE_HOSTS_FAM_VECTOR="vector"
ANSIBLE_HOSTS_FAM_DOTNET="dotnet"
ANSIBLE_HOSTS_FAM_DEPLOY_DOTNET_APP="deploy_dotnet_app"
echo "[$ANSIBLE_HOSTS_FAM_NGINX]
$SERVER_DOMAIN_NAME ansible_host=$SERVER_DOMAIN_NAME_IP

[$ANSIBLE_HOSTS_FAM_VECTOR]
$SERVER_DOMAIN_NAME ansible_host=$SERVER_DOMAIN_NAME_IP

[$ANSIBLE_HOSTS_FAM_DOTNET]
$SERVER_DOMAIN_NAME ansible_host=$SERVER_DOMAIN_NAME_IP

[$ANSIBLE_HOSTS_FAM_DEPLOY_DOTNET_APP]
$SERVER_DOMAIN_NAME ansible_host=$SERVER_DOMAIN_NAME_IP
" > $ANSIBLE_PATH_INV
#Считается, что папка group_vars есть и она всего одна
ANSIBLE_FILE_GRVARS_DIR="group_vars"
ANSIBLE_FILE_GRVARS_DIR_PATH=$(find . -type d -name "$ANSIBLE_FILE_GRVARS_DIR" -print)
ANSIBLE_FILE_GRVARS_FAM_NGINX_USER="user"
ANSIBLE_FILE_GRVARS_FAM_VECTOR_USER="user"
ANSIBLE_FILE_GRVARS_FAM_DOTNET_USER="user"
ANSIBLE_HOSTS_FAM_DEPLOY_DOTNET_APP_USER="user"
echo "ansible_user : $ANSIBLE_FILE_GRVARS_FAM_NGINX_USER
ansible_ssh_pass :   \"\"
ansible_ssh_private_key_file : $VAULT_SSH_KEY_PROJ_PATH
" > $ANSIBLE_FILE_GRVARS_DIR_PATH/$ANSIBLE_HOSTS_FAM_NGINX
echo "ansible_user : $ANSIBLE_FILE_GRVARS_FAM_VECTOR_USER
ansible_ssh_pass :   \"\"
ansible_ssh_private_key_file : $VAULT_SSH_KEY_PROJ_PATH
" > $ANSIBLE_FILE_GRVARS_DIR_PATH/$ANSIBLE_HOSTS_FAM_VECTOR
echo "ansible_user : $ANSIBLE_FILE_GRVARS_FAM_DOTNET_USER
ansible_ssh_pass :   \"\"
ansible_ssh_private_key_file : $VAULT_SSH_KEY_PROJ_PATH
" > $ANSIBLE_FILE_GRVARS_DIR_PATH/$ANSIBLE_HOSTS_FAM_DOTNET
echo "ansible_user : $ANSIBLE_HOSTS_FAM_DEPLOY_DOTNET_APP_USER
ansible_ssh_pass :   \"\"
ansible_ssh_private_key_file : $VAULT_SSH_KEY_PROJ_PATH
" > $ANSIBLE_FILE_GRVARS_DIR_PATH/$ANSIBLE_HOSTS_FAM_DEPLOY_DOTNET_APP



#Минипроверки
ls $ANSIBLE_FILE_GRVARS_DIR_PATH
ls $VAULT_SSH_KEY_PROJ_PATH



#Возвращаемся в первоначальную директорию
cd $NOW_PWD