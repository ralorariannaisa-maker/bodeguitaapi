# Bodeguita

Versión beta (RA3 – Taller de Programación de Aplicaciones; evolución del prototipo RA2) de una app web para una bodega: inventario, compras y ventas.
Hecho con Node.js, Vite y React (JavaScript). Cliente React + API REST en Node.js con base de datos SQLite (`bodeguita.db`) y un asistente de IA (OpenAI opcional). Requiere Node.js 22.5 o superior. Documentación completa en `DOCUMENTACION_RA3.md`. La moneda es el sol (S/).

## Comandos

```bash
npm install
npm run server   # API REST en http://localhost:3001 (otra terminal)
npm run dev      # abre http://localhost:5173
npm test         # pruebas de la API
npm run build    # genera la carpeta dist
```

## Usuario de prueba

- Usuario: `admin`
- Contraseña: `Admin123`

También puedes crear tu propio usuario en la pantalla de registro.

## Paleta y tipografía

| Uso | Color |
|---|---|
| Verde principal | `#1F6F4A` |
| Verde oscuro | `#14513A` |
| Verde claro | `#E3F1E9` |
| Ámbar (acento) | `#F2A900` |
| Ámbar claro | `#FFF3D1` |
| Rojo (errores) | `#B3261E` |
| Fondo | `#F6F5F0` |

Tipografía: **Inter** (con `system-ui` como respaldo).

## Despliegue de la API en un servidor externo

La API no tiene dependencias: solo necesita Node.js 22.5+ (o Docker con el `Dockerfile` incluido).

Variables de entorno del servidor:

| Variable | Uso |
|---|---|
| `PORT` | Puerto (los hostings lo asignan solos) |
| `DB_FILE` | Ruta de la base SQLite (por defecto `bodeguita.db`; en Docker `/data/bodeguita.db`) |
| `CORS_ORIGIN` | URL del cliente permitida, p. ej. `https://tuusuario.github.io` (por defecto `*`) |
| `OPENAI_API_KEY` | Opcional, activa el asistente con OpenAI |

**Ejemplo con Render:** sube el repositorio a GitHub → *New > Blueprint* (lee `render.yaml`) → define `CORS_ORIGIN`. Al terminar, la API queda en `https://<nombre>.onrender.com/api` (comprueba `/api/salud`). Sirve igual en Railway o Fly.io usando el `Dockerfile`.

**Cliente:** compila apuntando a la API publicada y sube `dist`:

```bash
VITE_API_URL=https://<nombre>.onrender.com/api npm run build   # PowerShell: $env:VITE_API_URL="..."; npm run build
```

Notas: el plan gratis de Render duerme tras 15 min sin uso (la primera petición tarda ~1 min) y no conserva `bodeguita.db` entre reinicios; para conservar datos hace falta un disco/volumen montado en `/data`. En Postman cambia la variable `base` a la URL pública.
