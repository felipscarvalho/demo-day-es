# Slides estáticos servidos por nginx. No EasyPanel: App > Source (Git) > Build: Dockerfile,
# porta do container 80.
FROM nginx:1.27-alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY apresentacao.html falas.html /usr/share/nginx/html/

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1/saude || exit 1
