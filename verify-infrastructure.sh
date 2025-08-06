#!/bin/bash

echo "🔍 Verificando Infraestrutura de Desenvolvimento Safras"
echo "======================================================"

# Verifica se os containers estão rodando
echo "📊 Status dos containers:"
docker compose -f .devcontainer/docker-compose.yml ps

echo ""
echo "🗄️ Verificando bancos de dados..."

# MySQL
echo "🐬 MySQL (localhost:3306):"
if docker compose -f .devcontainer/docker-compose.yml exec mysql mysql -u root -proot -e "SELECT 'MySQL OK' as status;" 2>/dev/null; then
    echo "   ✅ MySQL está funcionando"
    echo "   📋 Bancos disponíveis:"
    docker compose -f .devcontainer/docker-compose.yml exec mysql mysql -u root -proot -e "SHOW DATABASES;" 2>/dev/null | grep -v "Database"
else
    echo "   ❌ MySQL não está respondendo"
fi

# MariaDB
echo ""
echo "🐬 MariaDB (localhost:3307):"
if docker compose -f .devcontainer/docker-compose.yml exec mariadb mysql -u root -proot -e "SELECT 'MariaDB OK' as status;" 2>/dev/null; then
    echo "   ✅ MariaDB está funcionando"
    echo "   📋 Bancos disponíveis:"
    docker compose -f .devcontainer/docker-compose.yml exec mariadb mysql -u root -proot -e "SHOW DATABASES;" 2>/dev/null | grep -v "Database"
else
    echo "   ❌ MariaDB não está respondendo"
fi

# SQL Server
echo ""
echo "🗄️ SQL Server (localhost:1433):"
if docker compose -f .devcontainer/docker-compose.yml exec sqlserver /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P 'YourStrong!Passw0rd' -C -Q 'SELECT "SQL Server OK" as status;' 2>/dev/null; then
    echo "   ✅ SQL Server está funcionando"
    echo "   📋 Bancos disponíveis:"
    docker compose -f .devcontainer/docker-compose.yml exec sqlserver /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P 'YourStrong!Passw0rd' -C -Q 'SELECT name FROM sys.databases;' 2>/dev/null
else
    echo "   ❌ SQL Server não está respondendo"
fi

echo ""
echo "🔌 Informações de Conexão:"
echo "   MySQL:     localhost:3306 (root/root, safras_user/safras_pass)"
echo "   MariaDB:   localhost:3307 (root/root, safras_user/safras_pass)"
echo "   SQL Server: localhost:1433 (sa/YourStrong!Passw0rd)"
echo ""
echo "📁 Bancos de Dados:"
echo "   MySQL:     safras"
echo "   MariaDB:   safras_maria"
echo "   SQL Server: safras_sqlserver (será criado quando necessário)"
echo ""
echo "✅ Verificação concluída!" 