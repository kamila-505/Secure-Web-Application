FROM nginx:latest
COPY reverse-proxy.conf /etc/nginx/conf.d/default.conf
EXPOSE 80