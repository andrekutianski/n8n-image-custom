FROM n8nio/n8n:1.110.1

USER root

# Instalar dependências necessárias
RUN apk add --no-cache python3 make g++

USER node

# Copiar package.json para instalar os pacotes customizados
COPY package.json /home/node/package.json

# Instalar os pacotes customizados
RUN cd /home/node && npm install

# Certificar que os pacotes estão no diretório correto
RUN mkdir -p /home/node/.n8n/nodes
RUN cp -r /home/node/node_modules/@devlikeapro/n8n-nodes-chatwoot /home/node/.n8n/nodes/ 2>/dev/null || true
RUN cp -r /home/node/node_modules/@splainez/n8n-nodes-phonenumber-parser /home/node/.n8n/nodes/ 2>/dev/null || true
RUN cp -r /home/node/node_modules/n8n-nodes-evolution-api /home/node/.n8n/nodes/ 2>/dev/null || true

# Limpar cache do npm
RUN npm cache clean --force

EXPOSE 5678

CMD ["n8n"]