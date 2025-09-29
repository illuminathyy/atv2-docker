# Atividade Docker Compose - Ambiente Web Completo

Este repositório contém o código-fonte e os arquivos de configuração para executar uma aplicação web com PHP, Apache, MySQL e phpMyAdmin usando Docker Compose.

## Como Executar

**Pré-requisitos:** Docker e Docker Compose instalados.

1.  Clone este repositório.
2.  Navegue até a pasta raiz do projeto pelo terminal.
3.  Execute o comando:
    ```bash
    docker-compose up -d --build
    ```
4.  Acesse os serviços nos seguintes endereços:
    * **Aplicação PHP:** [http://localhost](http://localhost)
    * **phpMyAdmin:** [http://localhost:8080](http://localhost:8080)

## Imagem no Docker Hub

A imagem Docker para o serviço da aplicação (`app`) está disponível publicamente no seguinte endereço:

[Link do Docker Hub](https://hub.docker.com/r/dev_user/atividade-docker)
