# n8n Custom Image

Esta é uma imagem customizada do n8n versão 1.110.1 com pacotes adicionais para integração com Chatwoot, parser de números de telefone e Evolution API.

## Pacotes Incluídos

- `@devlikeapro/n8n-nodes-chatwoot` - Integração com Chatwoot
- `@splainez/n8n-nodes-phonenumber-parser` - Parser de números de telefone
- `n8n-nodes-evolution-api` - Integração com Evolution API

## Como usar

### Teste Local (Opcional)

1. Clone este repositório
2. Build e execute:
```bash
docker build -t n8n-custom:1.110.1 .
docker run -p 5678:5678 \
  -e N8N_BASIC_AUTH_ACTIVE=true \
  -e N8N_BASIC_AUTH_USER=admin \
  -e N8N_BASIC_AUTH_PASSWORD=password \
  -e DB_TYPE=sqlite \
  -e N8N_ENCRYPTION_KEY=test-key-32-chars \
  n8n-custom:1.110.1
```

3. Acesse http://localhost:5678
   - Usuário: admin
   - Senha: password

### Deploy na Railway

1. Conecte este repositório à Railway
2. Configure as seguintes variáveis de ambiente no dashboard da Railway:
   - `N8N_BASIC_AUTH_ACTIVE=true`
   - `N8N_BASIC_AUTH_USER=seu_usuario`
   - `N8N_BASIC_AUTH_PASSWORD=sua_senha`
   - `DB_TYPE=sqlite`
   - `N8N_ENCRYPTION_KEY=sua_chave_de_32_caracteres`

3. A Railway irá automaticamente detectar o Dockerfile e fazer o build da imagem

## Build Manual

```bash
docker build -t n8n-custom:1.110.1 .
docker run -p 5678:5678 -e N8N_BASIC_AUTH_ACTIVE=true -e N8N_BASIC_AUTH_USER=admin -e N8N_BASIC_AUTH_PASSWORD=password n8n-custom:1.110.1
```

## Estrutura do Projeto

- `Dockerfile` - Configuração da imagem Docker
- `package.json` - Dependências dos pacotes customizados
- `railway.toml` - Configuração para deploy na Railway