FROM node:20-alpine AS build

WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

FROM nginx:alpine



# Cria diretório para SSL
RUN mkdir -p /etc/nginx/ssl
COPY fullchain.pem /etc/nginx/ssl/fullchain.pem
COPY wildcard.key /etc/nginx/ssl/wildcard.key
RUN chmod 644 /etc/nginx/ssl/*

# Copia os arquivos buildados do Angular
COPY --from=build /app/dist/frontend-demo /usr/share/nginx/html
# Remove configuração padrão do Nginx
RUN rm /etc/nginx/conf.d/default.conf
# Copia configuração customizada do Nginx
COPY nginx.conf /etc/nginx/conf.d/default.conf


EXPOSE 443

CMD ["nginx", "-g", "daemon off;"]
