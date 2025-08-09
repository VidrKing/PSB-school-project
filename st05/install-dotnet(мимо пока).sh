#!/bin/bash

#Установка .NET Core взята из урока "Блок: Развертывание приложения .NET Core"
sudo apt update
sudo apt install curl libunwind8 gettext
curl -O https://download.visualstudio.microsoft.com/download/pr/316ad9ae-22cb-478b-b51e-47667f1e7027/7a13422c0951e9235b7692c610b83442/dotnet-sdk-6.0.422-linux-x64.tar.gz
sudo mv dotnet-sdk-6.0.422-linux-x64.tar.gz /usr/local
cd /usr/local
sudo tar -xvf dotnet-sdk-6.0.422-linux-x64.tar.gz
export PATH=$PATH:/usr/local

#Создание приложения Hello World взято из урока "Блок: Развертывание приложения .NET Core"
cd ~
mkdir myapp
cd myapp
dotnet new web
dotnet restore
dotnet build