# Campus360 · Dashboard de calidad (Docker)

## Ejecutar
    docker compose up -d --build
Abrir http://localhost:8080

## Sin compose
    docker build -t campus360-dashboard:1.0 .
    docker run -d --name campus360-dashboard -p 8080:80 campus360-dashboard:1.0

## Publicar en Docker Hub
    docker login
    docker tag campus360-dashboard:1.0 TU_USUARIO/campus360-dashboard:1.0
    docker push TU_USUARIO/campus360-dashboard:1.0

## Notas
- Sirve una página estática con nginx; no hay base de datos ni backend.
- Chart.js se descarga durante el build (requiere internet solo al construir).
- Datos sintéticos del taller Campus360.
