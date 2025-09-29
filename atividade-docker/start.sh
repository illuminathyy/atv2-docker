#!/bin/bash

# Define o diretório de dados do MySQL
MYSQL_DATA_DIR="/var/lib/mysql"

# Verifica se o diretório do banco de dados está vazio (primeira execução)
if [ -z "$(ls -A $MYSQL_DATA_DIR)" ]; then
    echo "Diretório do MySQL vazio. Inicializando o banco de dados..."

    # Inicializa a estrutura base do MySQL
    mysql_install_db --user=mysql --datadir=$MYSQL_DATA_DIR

    # Inicia o serviço do MySQL em background para poder importar os dados
    mysqld_safe --user=mysql --datadir=$MYSQL_DATA_DIR &
    
    # Espera alguns segundos para o serviço iniciar completamente
    sleep 5

    # Cria o usuário e o banco de dados e importa o script init.sql
    mysql -u root <<-EOSQL
        CREATE DATABASE IF NOT EXISTS ${DB_DATABASE};
        CREATE USER IF NOT EXISTS '${DB_USER}'@'%' IDENTIFIED BY '${DB_PASSWORD}';
        GRANT ALL PRIVILEGES ON ${DB_DATABASE}.* TO '${DB_USER}'@'%';
        FLUSH PRIVILEGES;
EOSQL
    
    # Importa os dados do arquivo init.sql
    mysql -u root ${DB_DATABASE} < /docker-entrypoint-initdb.d/init.sql

    # Para o serviço temporário do MySQL
    killall mysqld
    sleep 2
fi

# Inicia o serviço do MySQL em background de forma segura
exec mysqld_safe --user=mysql --datadir=$MYSQL_DATA_DIR &

# Inicia o Apache em primeiro plano (isso mantém o contêiner rodando)
exec apache2-foreground