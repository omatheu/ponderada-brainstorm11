#!/bin/bash

echo "🚀 Iniciando Infraestrutura de Desenvolvimento Safras"
echo "=================================================="

# Verifica se o Docker está rodando
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker não está rodando. Por favor, inicie o Docker primeiro."
    exit 1
fi

# Para containers existentes se houver
echo "🛑 Parando containers existentes..."
docker compose -f .devcontainer/docker-compose.yml down -v

# Remove volumes antigos se existirem
echo "🧹 Limpando volumes antigos..."
docker volume prune -f

# Inicia os containers
echo "🔧 Iniciando containers..."
docker compose -f .devcontainer/docker-compose.yml up -d

# Aguarda os containers estarem prontos
echo "⏳ Aguardando containers estarem prontos..."
sleep 30

# Verifica status dos containers
echo "📊 Status dos containers:"
docker compose -f .devcontainer/docker-compose.yml ps

# Aguarda os bancos estarem prontos para carregar os dumps
echo "📥 Aguardando bancos estarem prontos para carregar dumps..."
sleep 60

echo "✅ Dumps serão carregados automaticamente pelos containers!"
echo "   - MySQL: arquivos .sql em /docker-entrypoint-initdb.d/"
echo "   - MariaDB: arquivos .sql em /docker-entrypoint-initdb.d/"
echo "   - SQL Server: backup será restaurado manualmente se necessário"

echo ""
echo "✅ Infraestrutura iniciada com sucesso!"
echo ""
echo "📋 Informações de Conexão:"
echo "   MySQL:     localhost:3306 (root/root, safras_user/safras_pass)"
echo "   MariaDB:   localhost:3307 (root/root, safras_user/safras_pass)"
echo "   SQL Server: localhost:1433 (sa/YourStrong!Passw0rd)"
echo ""
echo "🗄️ Bancos de Dados:"
echo "   MySQL:     safras"
echo "   MariaDB:   safras_maria"
echo "   SQL Server: safras_sqlserver"
echo ""
echo "🔍 Para verificar os logs:"
echo "   docker compose -f .devcontainer/docker-compose.yml logs -f"
echo ""
echo "🛑 Para parar a infraestrutura:"
echo "   docker compose -f .devcontainer/docker-compose.yml down" 