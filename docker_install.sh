#!/bin/bash

# Colores para la salida
GREEN='\033[0;32m'
NC='\033[0m'

echo -e "${GREEN}1. Actualizando sistema y eliminando versiones antiguas...${NC}"
sudo apt-get update
sudo apt-get remove -y docker docker-engine docker.io containerd runc

echo -e "${GREEN}2. Instalando dependencias necesarias...${NC}"
sudo apt-get install -y ca-certificates curl gnupg lsb-release

echo -e "${GREEN}3. Configurando la llave GPG de Docker...${NC}"
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor --yes -o /etc/apt/keyrings/docker.gpg

echo -e "${GREEN}4. Agregando el repositorio oficial...${NC}"
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

echo -e "${GREEN}5. Instalando Docker Engine y Docker Compose...${NC}"
sudo apt-get update
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin

echo -e "${GREEN}6. Configurando permisos para el usuario actual ($USER)...${NC}"
sudo usermod -aG docker $USER

echo -e "${GREEN}¡Listo! Docker ha sido instalado.${NC}"
echo -e "IMPORTANTE: Para usar Docker sin 'sudo', cierra sesión y vuelve a entrar."
