FROM nginx:alpine

RUN rm -rf /usr/share/nginx/html/*

COPY . /usr/share/nginx/html/

ENV PORT=8080
EXPOSE 8080

CMD ["/bin/sh", "-c", "TARGET_PORT=${PORT:-8080}; cat <<EOF > /etc/nginx/conf.d/default.conf\nserver {\n    listen ${TARGET_PORT};\n    listen [::]:${TARGET_PORT};\n    server_name _;\n    root /usr/share/nginx/html;\n    index index.html;\n    location / {\n        try_files \\$uri \\$uri/ /index.html;\n    }\n}\nEOF\nexec nginx -g 'daemon off;'"]
