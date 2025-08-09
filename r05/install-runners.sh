#!/bin/bash

#Установка Docker взята из урока "Блок: HashiCorp Vault. Введение. Практика"
sudo apt install -y docker.io docker-compose

# Функция для проверки существования раннера с заданным именем с возможностью пересоздания раннера
runner_exists() {
  local name=$1
  echo $name
  if gitlab-runner list 2>&1 | grep "$name"; then
    echo "Раннер '$name' уже существует в системе"
    read -p "Вы хотите пересоздать раннер (y/n): " choice
    if [[ "$choice" == "y" ]]; then
      echo "Пересоздаём раннер'$name'..."
      # Удаление старого раннера
      gitlab-runner unregister --name "$name"
      # Регистрация нового
      return 1
    else
      echo "Окей, пересоздавать не будем '$name'"
      return 0
    fi
  else
    echo "Начинаем регистрировать раннер"
    return 1
  fi
}

#Установка gitlab-runner и подключение раннеров к проектам взята из урока "Блок: GitLab Runner's"
curl -L "https://packages.gitlab.com/install/repositories/runner/gitlab-runner/script.deb.sh" | sudo bash
sudo apt-get install gitlab-runner

#Создание shell-раннера под DomainService (предварительно проверяем, есть ли раннер с таким же названием и если есть, спрашиваем у пользователя, нужно ли пересоздавать)
DOMAINSERVICE_SHELL_RUNNER="domainservice-shell-runner"
runner_exists "$DOMAINSERVICE_SHELL_RUNNER"
i=$?
if [ $i -eq 1 ]; then
  gitlab-runner register \
    --non-interactive \
    --url "https://gitlab/" \
    --registration-token "$(vault kv get -field=registration_token -mount=students dbarazenko/gitlab/domainservice/runners)" \
    --executor "shell" \
    --name "$DOMAINSERVICE_SHELL_RUNNER" \
    --tag-list "project-shell-runner" \
    --run-untagged="true" \
    --locked="false" \
    --access-level="not_protected"
fi

#Создание docker-раннера под DomainService (предварительно проверяем, есть ли раннер с таким же названием и если есть, спрашиваем у пользователя, нужно ли пересоздавать)
DOMAINSERVICE_DOCKER_RUNNER="domainservice-docker-runner"
runner_exists "$DOMAINSERVICE_DOCKER_RUNNER"
i=$?
if [ $i -eq 1 ]; then
  gitlab-runner register \
    --non-interactive \
    --url "https://gitlab/" \
    --registration-token "$(vault kv get -field=registration_token -mount=students dbarazenko/gitlab/domainservice/runners)" \
    --executor "docker" \
    --name "$DOMAINSERVICE_DOCKER_RUNNER" \
    --tag-list "project-docker-runner" \
    --run-untagged="true" \
    --locked="false" \
    --access-level="not_protected" \
    --docker-image=docker
fi

#Создание shell-раннера под GatewayService (предварительно проверяем, есть ли раннер с таким же названием и если есть, спрашиваем у пользователя, нужно ли пересоздавать)
GATEWAYSERVICE_SHELL_RUNNER="gatewayservice-shell-runner"
runner_exists "$GATEWAYSERVICE_SHELL_RUNNER"
i=$?
if [ $i -eq 1 ]; then
  gitlab-runner register \
    --non-interactive \
    --url "https://gitlab/" \
    --registration-token "$(vault kv get -field=registration_token -mount=students dbarazenko/gitlab/gatewayservice/runners)" \
    --executor "shell" \
    --name "$GATEWAYSERVICE_SHELL_RUNNER" \
    --tag-list "project-shell-runner" \
    --run-untagged="true" \
    --locked="false" \
    --access-level="not_protected"
fi

#Создание docker-раннера под GatewayService (предварительно проверяем, есть ли раннер с таким же названием и если есть, спрашиваем у пользователя, нужно ли пересоздавать)
GATEWAYSERVICE_DOCKER_RUNNER="gatewayservice-docker-runner"
runner_exists "$GATEWAYSERVICE_DOCKER_RUNNER"
i=$?
if [ $i -eq 1 ]; then
  gitlab-runner register \
    --non-interactive \
    --url "https://gitlab/" \
    --registration-token "$(vault kv get -field=registration_token -mount=students dbarazenko/gitlab/gatewayservice/runners)" \
    --executor "docker" \
    --name "$GATEWAYSERVICE_DOCKER_RUNNER" \
    --tag-list "project-docker-runner" \
    --run-untagged="true" \
    --locked="false" \
    --access-level="not_protected" \
    --docker-image=docker
fi

COM_EXP="gitlab-runner run > /dev/null 2>&1 &"
BASHRC_FILE="$HOME/.bashrc"
if ! grep -qF "$COM_EXP" "$BASHRC_FILE"; then
  echo "$COM_EXP" >> ~/.bashrc
fi
gitlab-runner run > /dev/null 2>&1 &