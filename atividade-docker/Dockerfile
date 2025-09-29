# Usamos uma imagem oficial do PHP com Apache como base
FROM php:8.2-apache

# Instala as dependências necessárias: o cliente e servidor do MySQL (usamos o MariaDB que é compatível)
# E as extensões do PHP para se conectar ao MySQL (mysqli e pdo_mysql)
RUN apt-get update && apt-get install -y \
    mariadb-server \
    mariadb-client \
    && docker-php-ext-install mysqli pdo_mysql

# Copia os arquivos da aplicação PHP para a pasta padrão do Apache no contêiner
COPY ./src/ /var/www/html/

# Copia o script SQL de inicialização para uma pasta especial
# Scripts nesta pasta são frequentemente usados para inicializar bancos
COPY ./db/init.sql /docker-entrypoint-initdb.d/init.sql

# Copia nosso script de inicialização de serviços para o contêiner
COPY ./start.sh /usr/local/bin/start.sh

# Dá permissão de execução para o script
RUN chmod +x /usr/local/bin/start.sh

# Expõe a porta 80, que é a porta padrão do Apache
EXPOSE 80

# Define o script de inicialização como o comando de entrada do contêiner
ENTRYPOINT ["/usr/local/bin/start.sh"]