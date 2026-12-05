# PetVitta Club

O PetVitta Club é um e-commerce de rações, petiscos e suplementos para cães e gatos, com área do cliente, painel administrativo e chatbot de recomendação integrado à API Gemini.

| | |
|---|---|
| **Produção (Render)** | Cliente: https://petvitta.onrender.com/cliente/login |
| | Admin: https://petvitta.onrender.com/admin/login |

---

## Sumário

1. [Stack](#1-stack)
2. [Estrutura do projeto e dos scripts](#2-estrutura-do-projeto-e-dos-scripts)
3. [Variáveis de ambiente e chaves de API](#3-variáveis-de-ambiente-e-chaves-de-api)
4. [Executando localmente](#4-executando-localmente)
5. [Publicando no Render](#5-publicando-no-render)
6. [Credenciais de teste](#6-credenciais-de-teste)
7. [Testes end-to-end (Cypress)](#7-testes-end-to-end-cypress)

---

## 1. Stack

| Camada | Tecnologia |
|---|---|
| Linguagem | Java 21 |
| Framework | Spring Boot 4.1.0 (Web MVC, Data JPA, Validation, Thymeleaf) |
| Banco de dados | MySQL 8 (driver `mysql-connector-j`) |
| IA / Chatbot | Google Gemini 3.5 Flash Lite (google-genai 2.3.0) |
| Criptografia de senha | `spring-security-crypto` (BCrypt) |
| Build | Maven (wrapper `mvnw` incluso) |
| Deploy | Docker (multi-stage) no Render |
| Testes E2E | Cypress |

> **Observação:** o banco de dados utiliza a collation `utf8mb4_0900_ai_ci`, compatível com MySQL 8.0 ou superior. MariaDB e MySQL 5.7 não são compatíveis com o script `tabelas.sql` sem adaptações.

---

## 2. Estrutura do projeto e dos scripts

```
petvitta/
├── Scripts/                            # scripts SQL do banco
│   ├── tabelas.sql                     # 1º  cria o banco e todas as tabelas
│   ├── dados_dominio.sql               # 2º  tabelas de domínio (estados, status, gêneros, bandeiras...)
│   ├── clientes.sql                    # 3º  10 clientes + endereços + cartões
│   ├── produtos.sql                    # 4º  catálogo (rações, petiscos, suplementos e variações)
│   ├── cupons.sql                      # 5º  cupons promocionais e de troca
│   └── pedidos.sql                     # 6º  40 pedidos históricos
├── Dockerfile                          # build + runtime usados no Render
├── pom.xml
├── mvnw / mvnw.cmd                     # Maven Wrapper
├── cypress/ + cypress.config.js        # testes E2E
└── src/main/
    ├── java/com/project/petvitta/      # controller, service, repository, model, dto
    └── resources/
        ├── application.properties          # produção (lê variáveis de ambiente)
        ├── application-local.properties    # perfil "local"
        └── templates/ e static/            # Thymeleaf, CSS e JS
```

### Ordem obrigatória de execução

```
tabelas.sql → dados_dominio.sql → clientes.sql → produtos.sql → cupons.sql → pedidos.sql
```
---

## 3. Variáveis de ambiente e chaves de API

A aplicação utiliza configurações para a conexão com o banco de dados e a integração com a API do Google Gemini.

### 3.1. Ambiente local

No ambiente local, as configurações são realizadas no arquivo `src/main/resources/application-local.properties`.

| Propriedade | Descrição | Exemplo |
|---|---|---|
| `spring.datasource.url` | URL de conexão com o MySQL | `jdbc:mysql://localhost:3306/petvitta` |
| `spring.datasource.username` | Usuário do banco | `root` |
| `spring.datasource.password` | Senha do banco | `SUA_SENHA` |
| `gemini.api.key` | Chave da API Gemini | `SUA_CHAVE_API` |

### 3.2. Ambiente de produção (Render)

No ambiente de produção, as configurações são realizadas em **Environment Variables**, nas configurações do serviço da aplicação no Render.

| Variável | Obrigatória | Descrição | Exemplo |
|---|---|---|---|
| `SPRING_DATASOURCE_URL` | Sim | URL JDBC do banco MySQL de produção | `jdbc:mysql://HOST:4000/petvitta?sslMode=REQUIRED` |
| `SPRING_DATASOURCE_USERNAME` | Sim | Usuário do banco de dados | `USUARIO_DO_BANCO` |
| `SPRING_DATASOURCE_PASSWORD` | Sim | Senha do banco de dados | `SUA_SENHA` |
| `GEMINI_API_KEY` | Sim | Chave da API Gemini utilizada pelo chatbot | `SUA_CHAVE_API` |
| `PORT` | Não | Porta HTTP definida automaticamente pelo Render | `10000` |

### 3.3. Como obter a chave do Gemini

1. Acesse https://aistudio.google.com/apikey e entre com sua conta Google.
2. Clique em **Create API key** (escolha ou crie um projeto).
3. Copie a chave e use-a em `gemini.api.key` (local) ou em `GEMINI_API_KEY` (Render).

> A chave é obrigatória: sem ela a aplicação pode falhar ao iniciar, mesmo que você não use o chatbot.

---

## 4. Executando localmente

### 4.1 Pré-requisitos

- **JDK 21** (`java -version`)
- **MySQL 8** rodando em `localhost:3306` e um cliente (`mysql` CLI ou MySQL Workbench)
- **Git**
- Chave da API Gemini
- (Opcional) Node.js 18+ para o Cypress

O Maven não precisa estar instalado: use `./mvnw` (Linux/macOS) ou `mvnw.cmd` (Windows).

### 4.2 Clonar o projeto

```bash
git clone https://github.com/rafaellasiqueira/petvitta.git
cd petvitta
```

A pasta `Scripts/` já vem junto no clone, na raiz do projeto. Os comandos abaixo devem ser executados **a partir da raiz** (`petvitta/`).

### 4.3 Criar e popular o banco

**Opção A (recomendada): usar o `tabelas.sql`**

Na raiz do projeto, abra o terminal e execute os scripts na seguinte ordem:

```bash
mysql -u root -p --default-character-set=utf8mb4 < Scripts/tabelas.sql
mysql -u root -p --default-character-set=utf8mb4 petvitta < Scripts/dados_dominio.sql
mysql -u root -p --default-character-set=utf8mb4 petvitta < Scripts/clientes.sql
mysql -u root -p --default-character-set=utf8mb4 petvitta < Scripts/produtos.sql
mysql -u root -p --default-character-set=utf8mb4 petvitta < Scripts/cupons.sql
mysql -u root -p --default-character-set=utf8mb4 petvitta < Scripts/pedidos.sql
```

> **Windows:** o PowerShell não aceita o operador `<`. Execute os comandos no **cmd** ou no **Git Bash**.
>
> **Alternativa (MySQL Workbench):** abra os arquivos da pasta `Scripts/` e execute na ordem acima. Para os 5 últimos, deixe o schema `petvitta` selecionado.

**Opção B: deixar o Hibernate criar as tabelas**

O perfil `local` usa `ddl-auto=update`, que cria as tabelas que ainda não existem. Crie o banco vazio (`CREATE DATABASE petvitta;`), execute a aplicação uma vez e depois rode os scripts de `dados_dominio.sql` até `pedidos.sql`, **sem** executar o `tabelas.sql`.

### 4.4 Verificar a carga

No MySQL Workbench (ou no cliente `mysql`) execute:

```sql
USE petvitta;
SELECT COUNT(*) AS clientes FROM cliente;
SELECT COUNT(*) AS produtos FROM produto;
SELECT COUNT(*) AS variacoes FROM variacao_produto;
SELECT COUNT(*) AS cupons FROM cupom;
SELECT COUNT(*) AS pedidos FROM pedido;
```

### 4.5 Configurar e subir a aplicação

O projeto possui um perfil chamado `local`, utilizado para executar a aplicação no ambiente de desenvolvimento.

**1. Preencher o `application-local.properties`**

Abra o arquivo `src/main/resources/application-local.properties` e preencha os campos em branco:

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/petvitta
spring.datasource.username=root
spring.datasource.password=sua_senha
gemini.api.key=sua_chave_gemini
```

**2. Ativar o perfil `local`**

- **IntelliJ**: acesse Run → Edit Configurations. Se já existir uma configuração para PetvittaApplication, selecione-a. Caso contrário, clique em New e adicione uma configuração do tipo Application com os seguintes dados:

```properties
Name: PetVitta Teste
JRE: Java 21
Main class: PetvittaApplication
Program arguments: --spring.profiles.active=local,test
```
Clique em Apply e OK para salvar a configuração.

**3. Executar**

Execute a classe `PetvittaApplication`. A aplicação será iniciada em http://localhost:8080.

### 4.6 Acessar

| Área | URL |
|---|---|
| Loja / login do cliente | http://localhost:8080/cliente/login |
| Painel admin | http://localhost:8080/admin/login |

Credenciais no [§6](#6-credenciais-de-teste).

---

## 5. Publicando no Render

O deploy usa o `Dockerfile` da raiz: o primeiro estágio compila com Maven + JDK 21 (`mvn clean package -DskipTests`) e o segundo executa o JAR em uma imagem JRE 21 leve. A aplicação lê a porta da variável `PORT`, que o Render injeta automaticamente.

### 5.1 Banco de dados MySQL (TiDB Cloud)

O Render não oferece MySQL gerenciado (apenas PostgreSQL e Key Value). Por isso, é necessário utilizar um banco de dados MySQL externo.

Neste projeto utilizei o **TiDB Cloud**, serviço compatível com MySQL 8. Passo a passo:

1. Crie uma conta em https://tidbcloud.com e crie uma instância **Starter** (a opção gratuita). Escolha uma região próxima à do seu serviço no Render.
2. Na página **My TiDB**, clique no nome da instância e, no canto superior direito, em **Connect**.
3. Gere/defina a senha do banco e copie os dados de conexão exibidos:

   | Dado | Como aparece | Observação |
      |---|---|---|
   | Host | `gateway01.<regiao>.prod.aws.tidbcloud.com` | copie exatamente o do painel |
   | Porta | `4000` | |
   | Usuário | `<prefixo>.root` | o prefixo é parte do usuário, copie completo |
   | Senha | a que você gerou | guarde, ela não é exibida de novo |
   | Banco padrão | `test` | **não** use este; crie o `petvitta` (próximo passo) |

4. Crie o banco `petvitta` (pelo terminal ou pela aba SQL Editor do TiDB):

   ```bash
   mysql -h HOST -P 4000 -u USUARIO -p --ssl-mode=REQUIRED -e "CREATE DATABASE IF NOT EXISTS petvitta CHARACTER SET utf8mb4;"
   ```

5. Guarde esses dados: eles serão usados no §5.2 (carregar o banco) e no §5.4 (variáveis do Render). A conexão com o TiDB exige SSL, por isso a URL JDBC leva `sslMode=REQUIRED`.

> A interface do TiDB Cloud muda com o tempo; se algum nome de botão estiver diferente, consulte https://docs.pingcap.com/tidbcloud.

### 5.2 Criar a estrutura e popular o banco remoto

Faça isso **da sua máquina**, na raiz do projeto. O comando `mysql` precisa estar instalado (vem junto com o MySQL 8). No Windows, use o **Git Bash**, porque os comandos abaixo usam `sed` e o operador `<`.

Primeiro teste a conexão:

```bash
mysql -h HOST -P 4000 -u USUARIO -p --ssl-mode=REQUIRED -e "SELECT VERSION();"
```

Depois:

1. **Remova as 2 primeiras linhas do `tabelas.sql`** (`CREATE DATABASE IF NOT EXISTS petvitta;` e `USE petvitta;`). Na nuvem o usuário pode não ter permissão de criar banco, e o banco já foi criado no §5.1. Isso gera uma cópia temporária, sem alterar o arquivo do projeto:

   ```bash
   sed '1,2d' Scripts/tabelas.sql > /tmp/tabelas_remoto.sql
   ```

2. Execute os scripts na mesma ordem do §2, informando o banco de destino:

   ```bash
   REMOTO="-h HOST -P 4000 -u USUARIO -p --ssl-mode=REQUIRED --default-character-set=utf8mb4"

   mysql $REMOTO petvitta < /tmp/tabelas_remoto.sql
   for f in dados_dominio clientes produtos cupons pedidos; do
     mysql $REMOTO petvitta < Scripts/$f.sql
   done
   ```

   O `-p` pedirá a senha a cada comando. Se preferir o Workbench, crie uma conexão com o host remoto (SSL ligado), abra cada script de `Scripts/` e execute na ordem, removendo as 2 primeiras linhas do `tabelas.sql` no editor.

3. Verifique com as consultas do §4.4, conectado ao banco remoto.

> Em produção o `ddl-auto` é **`validate`**: o Hibernate não cria nem altera tabelas, ele só confere se o schema bate com as entidades. Por isso o `tabelas.sql` precisa estar aplicado **antes** do primeiro deploy.

### 5.3 Subir o código para o GitHub

O Render faz o deploy a partir de um repositório Git:

```bash
git add .
git commit -m "Preparar deploy"
git push origin main
```

Confirme que `Dockerfile`, `pom.xml` e `src/` estão no repositório e que **nenhuma senha ou chave** foi versionada.

### 5.4 Criar o Web Service

1. Entre em https://dashboard.render.com e clique em **New → Web Service**.
2. Conecte sua conta GitHub e selecione o repositório `petvitta`.
3. Preencha:

   | Campo | Valor |
      |---|---|
   | Name | `petvitta` (define o subdomínio `petvitta.onrender.com`) |
   | Language / Runtime | **Docker** (o Render detecta o `Dockerfile`) |
   | Branch | `main` |
   | Region | a mais próxima do seu banco |
   | Instance Type | Free ou superior |
   | Root Directory / Dockerfile Path | deixar o padrão (raiz) |

4. Em **Environment Variables**, adicione:

   | Key | Value |
      |---|---|
   | `SPRING_DATASOURCE_URL` | `jdbc:mysql://HOST:4000/petvitta?sslMode=REQUIRED` |
   | `SPRING_DATASOURCE_USERNAME` | usuário do TiDB (com o prefixo, ex.: `abc123.root`) |
   | `SPRING_DATASOURCE_PASSWORD` | senha do TiDB |
   | `GEMINI_API_KEY` | chave do Gemini |

   Não defina `PORT`: o Render injeta a porta e a aplicação já a respeita (`server.port=${PORT:8080}`).

   *(Opcional, instância de 512 MB)* adicione `JAVA_TOOL_OPTIONS` = `-XX:MaxRAMPercentage=75` para evitar que a JVM estoure a memória.

5. Em **Advanced**, defina **Health Check Path** como `/cliente/login`.
6. Clique em **Create Web Service**.

### 5.5 Acompanhar o deploy

Na aba **Logs** você verá, em ordem: build Maven (a primeira compilação demora alguns minutos), criação da imagem e a inicialização do Spring. O deploy está pronto quando aparecer algo como `Started PetvittaApplication` e o serviço ficar **Live**.

Teste:

- https://petvitta.onrender.com/cliente/login
- https://petvitta.onrender.com/admin/login

### 5.6 Atualizações

- **Código:** qualquer `git push` na branch `main` dispara novo deploy automático (*Auto-Deploy* ligado por padrão). Para forçar: **Manual Deploy → Deploy latest commit**.
- **Variáveis:** alterar em *Environment* reinicia o serviço.
- **Schema do banco:** como o `ddl-auto` é `validate`, se você alterar uma entidade JPA, aplique o `ALTER TABLE` correspondente no banco **antes** de publicar, senão a aplicação não sobe.

### 5.7 Limitação do plano gratuito

- O serviço **hiberna após ~15 minutos sem acesso**; a primeira requisição depois disso pode levar cerca de um minuto (a JVM precisa subir de novo).
---

## 6. Credenciais de teste

| Perfil | Login | Senha |
|---|---|---|
| **Admin** | `admin@petvittaclub.com` | `@Admin123` |
| **Cliente** (todos os 10 do `clientes.sql`) | ex.: `ana.souza01@email.com`, `bruna.lima02@email.com`, `ana.souza03@email.com` | `PetVitta@123` |

---

## 7. Testes end-to-end (Cypress) 

Com a aplicação rodando em `http://localhost:8080` e o banco populado e o node.js instalado, rode no terminal:

```bash
npm install
npx cypress open
```

Os testes ficam em `cypress/e2e/` (CRUD de cliente, gráfico, gestão de vendas eletrônicas e criação de pedido). Para testar a expiração de carrinho existe o `TesteController`, ativo **apenas** no profile `test` (`-Dspring-boot.run.profiles=test`).

---
