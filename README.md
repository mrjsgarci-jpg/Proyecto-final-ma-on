# Plataforma de Reservas y Ofertas Turísticas - Mañón

Proyecto final de Desarrollo Web: plataforma funcional para gestionar reservas y publicar ofertas turísticas en la comarca de Mañón (Galicia, España).

## Descripción del Proyecto

**Mañón Turismo** es una aplicación web full-stack que integra:

- **Frontend responsive** desarrollado con [Reflex](https://reflex.dev/) (Python)
- **API REST** con [FastAPI](https://fastapi.tiangolo.com/) conectada a **MySQL**
- **Despliegue** en Render y control de versiones con **GitFlow** en GitHub

### Páginas web

| Página | Ruta | Contenido |
|--------|------|-----------|
| **Inicio** | `/` | Formulario de búsqueda, ofertas turísticas con imágenes, contacto de la empresa |
| **Descripción** | `/descripcion/[id]` | Descripción general, detalles e itinerario de la oferta |
| **Reservas** | `/reservas/[id]` | Datos de contacto, detalles de actividad y descripción de pago |

### API REST

| Método | Endpoint | Descripción |
|--------|----------|-------------|
| `GET` | `/ofertas/` | Listar ofertas (filtro opcional: `?destino=`) |
| `GET` | `/ofertas/{id}` | Obtener una oferta |
| `POST` | `/reservas/` | Registrar una reserva |
| `GET` | `/reservas/` | Ver listado de reservas |
| `GET` | `/docs` | Documentación interactiva Swagger |

## Requisitos Previos

- Python 3.11 o superior
- MySQL 8.0 o superior
- Git

## Instalación y Ejecución

### 1. Clonar el repositorio

```bash
git clone https://github.com/TU_USUARIO/Proyecto-final-ma-on.git
cd Proyecto-final-ma-on
```

### 2. Crear entorno virtual e instalar dependencias

```bash
python -m venv .venv

# Windows
.venv\Scripts\activate

# Linux / macOS
source .venv/bin/activate

pip install -r requirements.txt
```

### 3. Configurar base de datos MySQL

```bash
mysql -u root -p < scripts/init_db.sql
```

Copia el archivo de entorno y edita las credenciales:

```bash
copy .env.example .env   # Windows
cp .env.example .env     # Linux/macOS
```

Ejemplo de `.env`:

```env
DATABASE_URL=mysql+pymysql://root:tu_password@localhost:3306/turismo_db
API_HOST=0.0.0.0
API_PORT=8000
REFLEX_API_URL=http://localhost:8000
```

### 4. Iniciar la API REST

```bash
python run_api.py
```

La API estará disponible en `http://localhost:8000` (documentación en `/docs`).

### 5. Iniciar el frontend Reflex

En otra terminal:

```bash
reflex init
reflex run
```

La web estará disponible en `http://localhost:3000`.

## Estructura de Carpetas

```
Proyecto-final-ma-on/
├── api/                          # Backend REST (FastAPI)
│   ├── main.py                   # Aplicación FastAPI
│   ├── config.py                 # Configuración
│   ├── database.py               # Conexión MySQL (SQLAlchemy)
│   ├── models.py                 # Modelos de datos
│   ├── schemas.py                # Validación Pydantic
│   ├── seed.py                   # Datos iniciales
│   └── routers/
│       ├── ofertas.py            # GET ofertas
│       └── reservas.py           # POST/GET reservas
├── plataforma_turistica/         # Frontend Reflex
│   ├── plataforma_turistica.py   # App principal
│   ├── api_client.py             # Cliente HTTP hacia la API
│   ├── styles.py                 # Estilos globales
│   ├── components/
│   │   ├── navbar.py
│   │   └── footer.py
│   └── pages/
│       ├── index.py              # Página de Inicio
│       ├── descripcion.py        # Página de Descripción
│       └── reservas.py           # Página de Reservas
├── assets/                       # Archivos estáticos
├── scripts/
│   └── init_db.sql               # Script SQL de inicialización
├── rxconfig.py                   # Configuración Reflex
├── run_api.py                    # Lanzador de la API
├── render.yaml                   # Configuración de despliegue Render
├── requirements.txt
├── .env.example
└── README.md
```

## GitFlow – Control de Versiones

Este proyecto utiliza [GitFlow](https://www.atlassian.com/git/tutorials/comparing-workflows/gitflow-workflow):

| Rama | Propósito |
|------|-----------|
| `main` | Código en producción (estable) |
| `develop` | Integración de nuevas funcionalidades |
| `feature/*` | Desarrollo de características (ej: `feature/pagina-reservas`) |
| `release/*` | Preparación de versiones |
| `hotfix/*` | Correcciones urgentes en producción |

### Flujo de trabajo

```bash
# Crear rama de feature desde develop
git checkout develop
git checkout -b feature/nueva-funcionalidad

# Al terminar, fusionar en develop
git checkout develop
git merge feature/nueva-funcionalidad

# Crear release
git checkout -b release/1.0.0
git checkout main
git merge release/1.0.0
git tag -a v1.0.0 -m "Versión 1.0.0"
```

## Despliegue en Render

1. Sube el proyecto a GitHub.
2. En [Render](https://render.com), crea un **Blueprint** desde `render.yaml` o dos **Web Services** manualmente.
3. Configura las variables de entorno:
   - **API**: `DATABASE_URL` (URL MySQL de Render o externa)
   - **Web**: `REFLEX_API_URL` (URL pública de la API)
4. Render construirá e iniciará ambos servicios automáticamente.

> **Nota:** Para MySQL en producción puedes usar [Render PostgreSQL](https://render.com/docs/databases) adaptando la URL, o un servicio externo como [PlanetScale](https://planetscale.com/) o [Railway MySQL](https://railway.app/).

## Seguridad de Reservas

- Validación estricta con **Pydantic** (email, teléfono, fechas, métodos de pago)
- Consultas parametrizadas con **SQLAlchemy** (prevención de SQL injection)
- Credenciales de BD en variables de entorno (nunca en el código)
- CORS configurable para producción

## Créditos y Enlaces Útiles

- **Autor:** Proyecto Final – Desarrollo Web
- **Framework frontend:** [Reflex](https://reflex.dev/docs)
- **Framework API:** [FastAPI](https://fastapi.tiangolo.com/)
- **Base de datos:** [MySQL](https://dev.mysql.com/doc/)
- **ORM:** [SQLAlchemy](https://www.sqlalchemy.org/)
- **Despliegue:** [Render](https://render.com/docs)
- **GitFlow:** [Atlassian GitFlow](https://www.atlassian.com/git/tutorials/comparing-workflows/gitflow-workflow)
- **Imágenes:** [Unsplash](https://unsplash.com/) (uso demostrativo)

---

© 2026 Mañón Turismo – Proyecto Final Desarrollo Web
