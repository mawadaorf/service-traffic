# utiliser image Node.js
FROM node:20

# dossier travail
WORKDIR /app

# copier package.json
COPY package*.json ./

# installer dépendances
RUN npm install

# copier tout projet
COPY . .

# exposer port NestJS
EXPOSE 3000

# démarrer NestJS
CMD ["npm", "run", "start:dev"]