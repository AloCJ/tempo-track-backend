# Tempo Track – Backend

API REST para un sistema de control de asistencia de empleados, desarrollado con **NestJS, TypeScript, Prisma ORM y MySQL**. Permite gestionar empleados, horarios, dispositivos de registro, asistencias, incidencias y estadísticas.

## Tecnologías

- **NestJS 11** – Framework backend.
- **TypeScript** – Lenguaje de programación.
- **Prisma ORM 6** – Acceso y gestión de datos.
- **MySQL 8** – Base de datos relacional.
- **Passport y JWT** – Autenticación.
- **bcrypt** – Hash de contraseñas.
- **Swagger** – Documentación de la API.
- **Docker y Docker Compose** – Contenerización del entorno.
- **Cloudinary y Multer** – Gestión y carga de imágenes.

## Funcionalidades

- **Autenticación y usuarios:** registro, inicio y cierre de sesión, consulta y actualización de usuarios y cambio de contraseña.
- **Empleados:** registro, consulta, actualización y eliminación de empleados, además de asignación de horarios.
- **Control de asistencia:** registro de eventos de asistencia y consulta de registros del día.
- **Dispositivos:** registro, validación, búsqueda y desactivación de dispositivos.
- **Horarios:** administración de conjuntos de horarios y sus detalles.
- **Reglas de asistencia:** creación, consulta, actualización y eliminación de reglas globales.
- **Incidencias:** gestión de ausencias y consulta por empleado o estado.
- **Estadísticas:** consultas individuales, generales y estadísticas avanzadas de asistencia, incluyendo registros puntuales, anticipados, tardíos y ausencias.

## Estructura del proyecto

Los módulos principales se encuentran organizados dentro de `src/modules`:

| Módulo | Responsabilidad |
|---|---|
| `auth` | Autenticación |
| `users` | Gestión de usuarios |
| `employee` | Gestión de empleados |
| `attendance` | Registro de asistencia |
| `attendance-stats` | Estadísticas |
| `device` | Administración de dispositivos |
| `schedule` | Horarios y detalles |
| `rules` | Reglas de asistencia |
| `absence` | Gestión de ausencias |

También cuenta con componentes compartidos para base de datos, decoradores e interceptores.

## Arquitectura

El backend está desarrollado siguiendo una **arquitectura hexagonal (Ports and Adapters) con enfoque modular**, separando las responsabilidades y favoreciendo el mantenimiento y la escalabilidad del sistema.

Cada módulo encapsula su propia lógica y se organiza en capas:

- **Domain:** contiene las entidades, interfaces de repositorios y tipos propios del dominio.
- **Application:** concentra los casos de uso y la lógica de aplicación.
- **Infrastructure:** implementa los adaptadores, controladores REST, repositorios y servicios externos.

Esta organización permite mantener separada la lógica de negocio de los mecanismos de entrada, persistencia y comunicación con otros servicios.

## API REST

La API utiliza el prefijo de ruta correspondiente a cada módulo.

| Método | Ruta | Descripción |
|---|---|---|
| POST | `/auth/login` | Iniciar sesión |
| POST | `/auth/register` | Registrar usuario |
| POST | `/auth/logout` | Cerrar sesión |
| GET | `/users` | Consultar usuarios |
| GET | `/users/me` | Consultar perfil |
| POST | `/employees/create` | Registrar empleado |
| GET | `/employees` | Consultar empleados |
| GET | `/employees/:matricula` | Consultar empleado por matrícula |
| GET | `/attendance/today` | Consultar asistencia del día |
| POST | `/attendance/event/:employeeId` | Registrar evento de asistencia |
| GET | `/devices` | Consultar dispositivos |
| POST | `/devices` | Registrar dispositivo |
| GET | `/schedule-sets` | Consultar horarios |
| POST | `/schedule-sets/create` | Crear horario |
| GET | `/rules/global` | Consultar reglas globales |
| GET | `/absences` | Consultar ausencias |
| POST | `/absences` | Registrar ausencia |
| GET | `/attendance-stats/employee` | Consultar estadísticas por empleado |
| GET | `/attendance-stats/company` | Consultar estadísticas generales |

La documentación completa de rutas, parámetros y esquemas está disponible mediante Swagger.

## Instalación y ejecución

### Requisitos

- Node.js
- Docker Desktop y Docker Compose
- Git

### 1. Clonar el repositorio

```bash
git clone https://github.com/AloCJ/tempo-track-backend.git
cd tempo-track-backend
```

### 2. Configurar variables de entorno

Crear un archivo `.env` en la raíz del proyecto con las siguientes variables:

```env
MYSQL_ROOT_PASSWORD=tu_contrasena
MYSQL_DATABASE=asistencias_control
JWT_SECRET=tu_clave_secreta
JWT_EXP=24h
DATABASE_URL=mysql://root:tu_contrasena@db:3306/asistencias_control
```

Los valores de conexión deben corresponder a la configuración de MySQL. No compartir ni subir el archivo `.env` al repositorio.

### 3. Levantar los contenedores

```bash
docker compose up -d --build
```

### 4. Ejecutar las migraciones

```bash
docker compose exec app npx prisma migrate deploy
```

### 5. Consultar la API

Una vez iniciada la aplicación:

- API: `http://localhost:3001`
- Swagger: `http://localhost:3001/api`

## Scripts disponibles

| Comando | Descripción |
|---|---|
| `npm run start` | Iniciar la aplicación |
| `npm run start:dev` | Ejecutar en modo desarrollo |
| `npm run start:debug` | Ejecutar en modo depuración |
| `npm run start:prod` | Ejecutar versión compilada |
| `npm run build` | Compilar el proyecto |
| `npm run migrate` | Aplicar migraciones pendientes |
| `npm run test` | Ejecutar pruebas |
| `npm run test:e2e` | Ejecutar pruebas end-to-end |
| `npm run test:cov` | Generar reporte de cobertura |

## Integración

Este backend forma parte de **Tempo Track** y se comunica mediante una API REST con el frontend desarrollado en Next.js y React.

---

**Proyecto académico de desarrollo de software.**
