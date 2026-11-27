FROM nginx:1.31-alpine

COPY index.html style.css /usr/share/nginx/html

EXPOSE 80