Resumen de despliegue

Ejecución local (Docker):
1. Copia .env.example a .env y edita MYSQL_ROOT_PASSWORD.
2. docker-compose up -d --build
3. Abre http://localhost:8080

Notas para producción (HTTPS automático):
- Recomiendo Render, DigitalOcean App Platform o Railway — todos ofrecen HTTPS automático si conectas el repo.
- Opción en Render: crear un "Web Service" apuntando al repositorio (usa Dockerfile). Añadir una "Managed Database" MySQL y ajustar variables de entorno (MYSQL_HOST, MYSQL_USER, MYSQL_PASSWORD, MYSQL_DATABASE).
- No subas credenciales (contraseñas, keys) en el repo; usa variables de entorno en la plataforma.

Seguridad:
- Cambia la contraseña por defecto.
- Protege las páginas administrativas, sanitiza inputs para evitar SQL injection (usa prepared statements).
- Guarda las claves de pago/PSE fuera del repo y en variables de entorno.
