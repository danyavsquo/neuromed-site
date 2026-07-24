FROM node:20-alpine
WORKDIR /app
RUN npm install -g serve@14
COPY . .
EXPOSE 8080
CMD ["sh","-c","serve -s . -l ${PORT:-8080}"]
