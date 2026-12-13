FROM node:24-alpine

WORKDIR /app

RUN npm install -g shenlun-essay-grading-scorelens-mcp@latest

ENTRYPOINT ["scorelens", "mcp"]
