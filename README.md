# Atividade prática 5 - Docker Desktop, imagens e containers

## Identificação

Nome: Marcus Williann Neres Dos Santos
Matrícula: 2224290017

## Disciplina

ADS031 - Manutenção de Software e DevOps

## Descrição

Este projeto foi desenvolvido para a Atividade Prática 5, com o objetivo de praticar a criação de imagens e containers utilizando Docker Desktop.

A atividade consiste em criar uma imagem MySQL a partir de um `Dockerfile`, executar um container, criar um banco de dados, inserir registros em uma tabela e testar a persistência dos dados utilizando volume Docker.

## Estrutura do projeto

```text
docker-introducao/
├── Dockerfile
├── README.md
├── .gitignore
└── api/
    └── db/
        └── script.sql
```

## Tecnologias utilizadas

* Docker Desktop
* MySQL
* VS Code
* Git
* GitHub

## Arquivos principais

### Dockerfile

Arquivo responsável por criar a imagem MySQL personalizada.

```dockerfile
# Nome: Marcus Williann Neres Dos Santos
# Matrícula: 2224290017
# Atividade prática 5 - Criação de imagem MySQL com Docker

FROM mysql:latest

ENV MYSQL_ROOT_PASSWORD=teste
```

### script.sql

Arquivo localizado em:

```text
api/db/script.sql
```

Ele cria o banco de dados `bd_produtos`, cria a tabela `produtos` e insere os produtos utilizados na atividade.

## Comandos utilizados

### Criar a imagem Docker

```bash
docker build -t mysql-image .
```

### Verificar as imagens criadas

```bash
docker images
```

### Executar o container MySQL sem volume

```bash
docker run -d --rm --name mysql-container mysql-image
```

### Verificar se o container está em execução

```bash
docker ps
```

### Executar o script SQL dentro do container

Estando na raiz do projeto:

```bash
docker exec -i mysql-container mysql -uroot -pteste < api/db/script.sql
```

Estando dentro da pasta `api/db`:

```bash
docker exec -i mysql-container mysql -uroot -pteste < script.sql
```

### Acessar o terminal do container

```bash
docker exec -it mysql-container bash
```

### Acessar o MySQL dentro do container

```bash
mysql -uroot -p
```

Senha utilizada:

```text
teste
```

### Selecionar o banco de dados

```sql
USE bd_produtos;
```

### Consultar os produtos cadastrados

```sql
SELECT * FROM produtos;
```

### Sair do MySQL

```sql
exit;
```

### Sair do container

```bash
exit
```

### Parar o container

```bash
docker stop mysql-container
```

## Teste de persistência com volume

Durante a atividade, foi verificado que os dados criados dentro do container são perdidos quando ele é parado e recriado sem volume.

Para resolver isso, foi utilizado um volume Docker, mapeando uma pasta local para a pasta de dados do MySQL dentro do container.

### Executar o container com volume no Git Bash

```bash
MSYS_NO_PATHCONV=1 docker run -d -v "$(pwd)/api/db/dados-mysql:/var/lib/mysql" --rm --name mysql-container mysql-image
```

### Executar o container com volume no PowerShell

```bash
docker run -d -v "${PWD}/api/db/dados-mysql:/var/lib/mysql" --rm --name mysql-container mysql-image
```

Com o volume, os dados do banco ficam salvos na pasta:

```text
api/db/dados-mysql
```

Assim, mesmo após parar e executar novamente o container, os dados permanecem persistidos.

## Teste final

Após executar o container com volume, o script SQL foi restaurado novamente:

```bash
docker exec -i mysql-container mysql -uroot -pteste < api/db/script.sql
```

Depois, o container foi acessado:

```bash
docker exec -it mysql-container bash
```

Em seguida, foi acessado o MySQL:

```bash
mysql -uroot -p
```

Foram executados os comandos:

```sql
USE bd_produtos;
SELECT * FROM produtos;
```

O resultado esperado foi a exibição dos produtos cadastrados na tabela `produtos`.

## Resultado

A atividade foi concluída com:

* Criação da imagem Docker `mysql-image`;
* Execução do container `mysql-container`;
* Criação do banco de dados `bd_produtos`;
* Criação da tabela `produtos`;
* Inserção de 6 produtos;
* Execução de comandos SQL dentro do container;
* Teste de persistência com volume Docker;
* Organização dos arquivos do projeto;
* Envio do projeto para o GitHub.


