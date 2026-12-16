FROM nginx:alpine
   COPY . /usr/share/nginx/html
   CMD ["/bin/sh", "-c", "sed -i 's/listen  *80;/listen '\"$PORT\"';/g' /etc/nginx/conf.d/default.conf && nginx -g 'daemon off;'"]
