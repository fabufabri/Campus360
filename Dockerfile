# Etapa 1: descarga Chart.js para que el dashboard funcione sin depender de un CDN en producción
FROM alpine:3.20 AS vendor
RUN apk add --no-cache curl
RUN mkdir -p /out && curl -fsSL -o /out/chart.umd.min.js \
    https://cdnjs.cloudflare.com/ajax/libs/Chart.js/4.4.1/chart.umd.min.js

# Etapa 2: servidor web estático
FROM nginx:1.27-alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY site/ /usr/share/nginx/html/
COPY --from=vendor /out/chart.umd.min.js /usr/share/nginx/html/chart.umd.min.js
# Usar la copia local de Chart.js en lugar del CDN
RUN sed -i 's#https://cdnjs.cloudflare.com/ajax/libs/Chart.js/4.4.1/chart.umd.min.js#chart.umd.min.js#' /usr/share/nginx/html/index.html \
 && grep -q 'src="chart.umd.min.js"' /usr/share/nginx/html/index.html
EXPOSE 80
HEALTHCHECK --interval=30s --timeout=3s CMD wget -qO- http://127.0.0.1/ >/dev/null || exit 1
