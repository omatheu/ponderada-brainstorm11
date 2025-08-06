# Infraestrutura de Desenvolvimento - Projeto Safras

## 📋 Visão Geral

Este projeto contém uma infraestrutura completa de desenvolvimento com três bancos de dados:
- **MySQL 8.0** - Dados de 2016-2018 e 2021-2024
- **MariaDB 10.11** - Dados de 2019-2020
- **SQL Server 2019** - Dados de 2009-2015

## 🚀 Início Rápido

### Pré-requisitos
- Docker e Docker Compose instalados
- 8GB RAM disponível (recomendado)
- 20GB espaço em disco

### Executar Infraestrutura
```bash
# Inicia toda a infraestrutura automaticamente
./start-infrastructure.sh
```

## 📊 Estrutura dos Dados

### MySQL (Porta 3306)
- **Database:** `safras`
- **Dumps carregados:**
  - `Dump_Safras_2016a2018_(MySQL).sql` (30MB)
  - `Dump_Safras_2021a2024_(MySQL).sql` (70MB)
  - `Codeetech_Safras_2016_a_2022.sql` (114MB)

### MariaDB (Porta 3307)
- **Database:** `safras_maria`
- **Dumps carregados:**
  - `Dump_Safras_2019a2020_(MariaDB).sql` (211MB)

### SQL Server (Porta 1433)
- **Database:** `safras_sqlserver`
- **Dumps carregados:**
  - `Dump_Safras_2009a2015_(SQL_Server).dmp` (32MB)

## 🔌 Informações de Conexão

### MySQL
```bash
Host: localhost
Port: 3306
Database: safras
User: root
Password: root
# OU
User: safras_user
Password: safras_pass
```

### MariaDB
```bash
Host: localhost
Port: 3307
Database: safras_maria
User: root
Password: root
# OU
User: safras_user
Password: safras_pass
```

### SQL Server
```bash
Host: localhost
Port: 1433
Database: safras_sqlserver
User: sa
Password: YourStrong!Passw0rd
```

## 🛠️ Comandos Úteis

### Gerenciar Containers
```bash
# Iniciar infraestrutura
docker compose -f .devcontainer/docker-compose.yml up -d

# Parar infraestrutura
docker compose -f .devcontainer/docker-compose.yml down

# Ver logs
docker compose -f .devcontainer/docker-compose.yml logs -f

# Ver status dos containers
docker compose -f .devcontainer/docker-compose.yml ps
```

### Conectar aos Bancos
```bash
# MySQL
mysql -h localhost -P 3306 -u root -proot safras

# MariaDB
mysql -h localhost -P 3307 -u root -proot safras_maria

# SQL Server (requer sqlcmd)
sqlcmd -S localhost,1433 -U sa -P "YourStrong!Passw0rd" -C -d safras_sqlserver
```

### Verificar Dados
```bash
# MySQL - Listar tabelas
mysql -h localhost -P 3306 -u root -proot safras -e "SHOW TABLES;"

# MariaDB - Contar registros
mysql -h localhost -P 3307 -u root -proot safras_maria -e "SELECT COUNT(*) FROM adubacao;"

# SQL Server - Verificar tabelas
sqlcmd -S localhost,1433 -U sa -P "YourStrong!Passw0rd" -C -d safras_sqlserver -Q "SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_TYPE = 'BASE TABLE';"
```

## 📁 Estrutura de Arquivos

```
mod11/
├── .devcontainer/
│   ├── docker-compose.yml          # Configuração dos containers
│   └── devcontainer.json           # Configuração do VS Code
├── dumps/
│   ├── init-mysql.sh               # Script de inicialização MySQL
│   ├── init-mariadb.sh             # Script de inicialização MariaDB
│   ├── init-sqlserver.sh           # Script de inicialização SQL Server
│   ├── Dump_Safras_2016a2018_(MySQL).sql
│   ├── Dump_Safras_2019a2020_(MariaDB).sql
│   ├── Dump_Safras_2021a2024_(MySQL).sql
│   ├── Dump_Safras_2009a2015_(SQL_Server).dmp
│   └── Codeetech_Safras_2016_a_2022.sql
├── start-infrastructure.sh         # Script principal de inicialização
└── README-INFRASTRUCTURE.md        # Esta documentação
```

## 🔧 Solução de Problemas

### Container não inicia
```bash
# Verificar logs específicos
docker compose -f .devcontainer/docker-compose.yml logs mysql
docker compose -f .devcontainer/docker-compose.yml logs mariadb
docker compose -f .devcontainer/docker-compose.yml logs sqlserver
```

### Dumps não carregam
```bash
# Verificar se os arquivos existem
ls -la dumps/

# Executar scripts manualmente
docker compose -f .devcontainer/docker-compose.yml exec mysql bash -c "cd /docker-entrypoint-initdb.d && ./init-mysql.sh"
```

### Problemas de memória
```bash
# Aumentar memória do Docker (Docker Desktop)
# Settings > Resources > Memory: 8GB

# Ou limitar recursos no docker-compose.yml
services:
  mysql:
    deploy:
      resources:
        limits:
          memory: 2G
```

### Portas já em uso
```bash
# Verificar portas em uso
netstat -tulpn | grep :3306
netstat -tulpn | grep :3307
netstat -tulpn | grep :1433

# Parar serviços conflitantes ou alterar portas no docker-compose.yml
```

## 📈 Monitoramento

### Verificar uso de recursos
```bash
# Uso de CPU e memória
docker stats

# Espaço em disco dos volumes
docker system df
```

### Backup dos dados
```bash
# Backup MySQL
docker compose -f .devcontainer/docker-compose.yml exec mysql mysqldump -u root -proot safras > backup_mysql.sql

# Backup MariaDB
docker compose -f .devcontainer/docker-compose.yml exec mariadb mysqldump -u root -proot safras_maria > backup_mariadb.sql

# Backup SQL Server
docker compose -f .devcontainer/docker-compose.yml exec sqlserver /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P "YourStrong!Passw0rd" -C -Q "BACKUP DATABASE safras_sqlserver TO DISK = '/var/opt/mssql/backups/backup_sqlserver.bak'"
```

## 🎯 Próximos Passos

1. **Análise de Dados:** Use os dados carregados para suas análises
2. **Desenvolvimento:** Conecte suas aplicações aos bancos
3. **Integração:** Considere unificar os dados em um data warehouse
4. **Backup:** Configure backups automáticos dos dados

## 📞 Suporte

Para problemas específicos:
1. Verifique os logs dos containers
2. Consulte a seção de solução de problemas
3. Verifique se todos os pré-requisitos estão atendidos
4. Considere reiniciar a infraestrutura completa

---

*Infraestrutura configurada para análise de dados agrícolas Safras (2016-2024)* 