# Tempo Track – Backend

API REST para un sistema de gestión y control de asistencia de empleados, desarrollado con **NestJS, TypeScript, Prisma ORM y MySQL**. Forma parte de Tempo Track, una aplicación web que permite administrar empleados, horarios, dispositivos de registro, asistencias, incidencias y estadísticas.

El backend centraliza la lógica de negocio y la gestión de datos mediante una API REST que se comunica con el frontend desarrollado en Next.js y React.

## Tecnologías utilizadas

| Tecnología | Descripción |
|---|---|
| **NestJS 11** | Framework de Node.js utilizado para desarrollar la API mediante módulos, controladores, servicios y mecanismos de inyección de dependencias. |
| **TypeScript** | Lenguaje utilizado para implementar la lógica del backend con tipado estático. |
| **Prisma ORM 6** | ORM que facilita la interacción con MySQL mediante modelos, consultas tipadas y migraciones de base de datos. |
| **MySQL 8** | Sistema de gestión de bases de datos relacional utilizado para almacenar la información del sistema. |
| **Passport y JWT** | Herramientas utilizadas para implementar la autenticación y proteger las rutas mediante tokens. |
| **bcrypt** | Biblioteca utilizada para generar hashes de contraseñas y validar credenciales. |
| **Swagger** | Herramienta para documentar y consultar los endpoints de la API. |
| **Docker y Docker Compose** | Herramientas utilizadas para ejecutar y administrar el entorno de base de datos. |
| **Cloudinary** | Servicio externo para almacenar las fotografías de los empleados. |
| **Multer** | Middleware de Express utilizado para recibir archivos enviados mediante solicitudes HTTP multipart/form-data. |
| **class-validator** | Biblioteca para definir reglas de validación en objetos y DTO. |
| **Axios** | Cliente HTTP utilizado para realizar solicitudes a servicios externos cuando es necesario. |

## Arquitectura del proyecto

El backend está organizado mediante una **arquitectura hexagonal (Ports and Adapters) con enfoque modular**, separando las responsabilidades del dominio, la lógica de aplicación y los mecanismos de infraestructura.

Esta organización permite mantener la lógica de negocio separada de los detalles técnicos, facilitando el mantenimiento y la evolución de los módulos.

### Organización por capas

Cada módulo agrupa los componentes relacionados con una funcionalidad y distribuye sus responsabilidades en diferentes capas:

| Capa | Responsabilidad |
|---|---|
| `domain` | Contiene las entidades, interfaces de repositorios y tipos que representan las reglas y estructuras del dominio. |
| `application` | Contiene los casos de uso que coordinan la ejecución de las operaciones del sistema y los puertos que necesitan para interactuar con el exterior. |
| `infrastructure` | Implementa los adaptadores técnicos, como controladores HTTP, repositorios con Prisma e integraciones con servicios externos. |

### Flujo general de una solicitud

1. El frontend realiza una solicitud HTTP a un endpoint de la API.
2. El controlador recibe los datos y los dirige al caso de uso correspondiente.
3. El caso de uso ejecuta la lógica de aplicación y utiliza las interfaces definidas para acceder a los recursos necesarios.
4. Los adaptadores de infraestructura implementan las operaciones de persistencia o integración con servicios externos.
5. El resultado regresa al controlador y se entrega al frontend mediante una respuesta HTTP.

### Estructura de directorios

Los módulos principales se encuentran organizados dentro de `src/modules`:

```text
src/
├── modules/
│   ├── auth/
│   ├── users/
│   ├── employee/
│   ├── attendance/
│   ├── attendance-stats/
│   ├── device/
│   ├── schedule/
│   ├── rules/
│   └── absence/
│
├── common/
│   ├── decorators/
│   └── interceptors/
│
├── database/
│
└── main.ts

prisma/
├── schema.prisma
└── migrations/
```

La estructura representa los principales módulos y componentes compartidos del proyecto.

## Módulos y funcionalidades

### Autenticación y usuarios

- Registro de usuarios.
- Inicio y cierre de sesión.
- Autenticación mediante JWT.
- Protección de rutas.
- Consulta y actualización de información de usuarios.
- Cambio de contraseña.
- Almacenamiento de contraseñas mediante hashes con bcrypt.

### Gestión de empleados

- Registro, consulta, actualización y eliminación de empleados.
- Consulta de empleados por matrícula.
- Validación de matrícula y número telefónico.
- Asignación y administración de horarios.
- Recepción de fotografías mediante Multer.
- Almacenamiento de fotografías en Cloudinary.
- Registro de la URL de la fotografía en la base de datos.

### Control de asistencia

- Registro de eventos de asistencia.
- Consulta de registros correspondientes al día.
- Asociación de eventos con los empleados.

### Administración de dispositivos

- Registro de dispositivos.
- Validación y búsqueda.
- Desactivación de dispositivos.

### Gestión de horarios

- Creación y consulta de conjuntos de horarios.
- Administración de los detalles asociados a cada conjunto.

### Reglas de asistencia

- Creación y consulta de reglas globales.
- Actualización y eliminación de reglas.

### Incidencias

- Registro y administración de ausencias.
- Consulta de incidencias por empleado o estado.

### Estadísticas

- Consultas estadísticas por empleado.
- Estadísticas generales de la empresa.
- Consultas avanzadas de asistencia.
- Clasificación de registros puntuales, anticipados y tardíos, así como ausencias.

## Base de datos y Prisma ORM

El proyecto utiliza **MySQL 8** como sistema de gestión de base de datos y **Prisma ORM** como herramienta de acceso a los datos.

Prisma permite definir la estructura de la base de datos mediante el archivo `schema.prisma`, donde se establecen los modelos, campos, tipos de datos y relaciones entre las entidades.

Sus principales responsabilidades en el proyecto son:

- Definición de modelos y relaciones mediante Prisma Schema.
- Consultas y operaciones CRUD desde el backend.
- Acceso tipado a los registros mediante Prisma Client.
- Control de cambios en la estructura de la base de datos mediante migraciones.

Las migraciones se encuentran organizadas dentro de `prisma/migrations`, lo que permite mantener un historial de los cambios realizados al esquema de la base de datos.

## Integración con servicios externos

### Cloudinary

El módulo de empleados utiliza Cloudinary para almacenar las fotografías asociadas a cada registro.

El flujo de carga funciona de la siguiente manera:

1. El frontend envía la fotografía mediante una solicitud `multipart/form-data`.
2. Multer recibe el archivo en el backend.
3. El servicio de Cloudinary realiza la carga de la imagen.
4. Cloudinary devuelve una URL segura.
5. El backend almacena la URL en el registro correspondiente del empleado.

### Autenticación mediante JWT

La autenticación utiliza Passport y JWT para validar las credenciales y controlar el acceso a las rutas protegidas.

Después de iniciar sesión correctamente, el backend genera un token JWT y lo establece en una cookie con las opciones de seguridad configuradas en la aplicación.

## Arquitectura

El backend está desarrollado siguiendo una **arquitectura hexagonal (Ports and Adapters) con enfoque modular**, separando las responsabilidades y favoreciendo el mantenimiento y la escalabilidad del sistema.

Cada módulo encapsula su propia lógica y se organiza en capas:

- **Domain:** contiene las entidades, interfaces de repositorios y tipos propios del dominio.
- **Application:** concentra los casos de uso y la lógica de aplicación.
- **Infrastructure:** implementa los adaptadores, controladores REST, repositorios y servicios externos.

Esta organización permite mantener separada la lógica de negocio de los mecanismos de entrada, persistencia y comunicación con otros servicios.

## API REST

La comunicación entre el frontend y el backend se realiza mediante endpoints REST, utilizando solicitudes HTTP y respuestas en formato JSON.

Algunos de los principales endpoints son:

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

La documentación de la API está disponible mediante Swagger, donde se pueden consultar los endpoints, parámetros y esquemas de las solicitudes.

## Instalación y ejecución

### Requisitos

- Node.js y npm.
- Docker Desktop y Docker Compose.
- Git.
- Cuenta de Cloudinary.

### 1. Clonar el repositorio

```bash
git clone https://github.com/AloCJ/tempo-track-backend.git
cd tempo-track-backend
```

### 2. Instalar dependencias

```bash
npm install
```

### 3. Configurar variables de entorno

Crear un archivo `.env` en la raíz del proyecto:

```env
MYSQL_ROOT_PASSWORD=tu_contrasena
MYSQL_DATABASE=asistencias_control
JWT_SECRET=tu_clave_secreta
JWT_EXP=24h
DATABASE_URL=mysql://root:tu_contrasena@localhost:3306/asistencias_control

CLOUDINARY_NAME=tu_cloud_name
CLOUDINARY_KEY=tu_api_key
CLOUDINARY_SECRET=tu_api_secret
```

Las credenciales de Cloudinary se obtienen desde el panel de configuración de la cuenta.

Los valores de conexión deben corresponder a la configuración de MySQL. No compartir ni subir el archivo `.env` al repositorio.

### 4. Levantar la base de datos

Iniciar el servicio de MySQL mediante Docker Compose:

```bash
docker compose up -d db
```

### 5. Ejecutar las migraciones

```bash
npm run migrate
```

### 6. Iniciar el backend

```bash
npm run start:dev
```

Una vez iniciada la aplicación:

- **API:** `http://localhost:3001`
- **Swagger:** `http://localhost:3001/api`

## Scripts disponibles

| Comando | Descripción |
|---|---|
| `npm run start` | Iniciar la aplicación. |
| `npm run start:dev` | Ejecutar en modo desarrollo con recarga automática. |
| `npm run start:debug` | Ejecutar en modo depuración. |
| `npm run start:prod` | Iniciar la versión compilada. |
| `npm run build` | Compilar el proyecto. |
| `npm run migrate` | Aplicar migraciones pendientes. |
| `npm run test` | Ejecutar pruebas unitarias. |
| `npm run test:e2e` | Ejecutar pruebas end-to-end. |
| `npm run test:cov` | Generar reporte de cobertura. |

## Integración con el frontend

Este backend forma parte de **Tempo Track** y se comunica mediante una API REST con el frontend desarrollado en **Next.js y React**.

El frontend consume los endpoints para realizar operaciones de autenticación, gestión de empleados, horarios, dispositivos, asistencias, incidencias y estadísticas.

**Proyecto académico de desarrollo de software.**
