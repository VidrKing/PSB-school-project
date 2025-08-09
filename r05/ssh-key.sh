#!/bin/bash

#Копипаст из psb_school_ansible_prac_2.sh

#Создание ключей для r05 и st05
#Затянул с выполнением задания и нет времени на придумывание какой-то лазейки, как это сделать в полностью автоматическом режиме
#Так что в полуавтомате
#Себе на подумать, можно часть скрипта отработать на RDS и с него кинуть через скрипт закрытый ключ на раннер, а публичный на st
SSH_KEY_PATH="/home/user/.ssh" #Заменить в лоб прописанный путь, фиг знает, какое имя у пользователя
SSH_KEY_ST_PATH="/home/user/.ssh"
mkdir $SSH_KEY_PATH
SSH_KEY_NAME="proj_key_from_r_to_st"
#rm $SSH_KEY_PATH/$SSH_KEY_NAME
#rm $SSH_KEY_PATH/$SSH_KEY_NAME.pub
ssh-keygen -t rsa -f $SSH_KEY_PATH/$SSH_KEY_NAME -N ""
PUBLIC_KEY_FOR_ST=$(cat $SSH_KEY_PATH/$SSH_KEY_NAME.pub)
echo "!!! Запустите следующую команду на st05 для корректной работы r05 !!! : 
echo \"$PUBLIC_KEY_FOR_ST\" >> $SSH_KEY_ST_PATH/authorized_keys"
read -p "Наберите 1 для продолжения работы скрипта. В ином случае скрипт завершится:  " CHECK_ST05_COMMAND
if [[ $CHECK_ST05_COMMAND != 1 ]]; then
  exit 1
fi