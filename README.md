# Mi Aplicación Flask Containerizada

Una aplicación web simple desarrollada con Flask que muestra una página personalizable con variables de entorno.

## ¿Qué hace esta aplicación?

Esta aplicación Flask crea una página web dinámica que:
- Muestra un título personalizable
- Permite cambiar colores de fondo y texto
- Incluye una imagen configurable
- Muestra el hostname del contenedor donde se ejecuta
- Es completamente configurable mediante variables de entorno

Perfecta para demostraciones de contenedores Docker y despliegues personalizables.

## Variables de Entorno

La aplicación utiliza las siguientes variables de entorno para su configuración:

### Variables de Flask
- **FLASK_APP**: Define el archivo principal de la aplicación Flask
  - Valor por defecto: `app.py`
  - Función: Especifica qué archivo contiene la aplicación Flask

- **FLASK_RUN_HOST**: Define la dirección IP en la que Flask escuchará
  - Valor por defecto: `0.0.0.0`
  - Función: Permite que la aplicación sea accesible desde cualquier interfaz de red

- **FLASK_RUN_PORT**: Define el puerto en el que Flask escuchará
  - Valor por defecto: `80`
  - Función: Especifica el puerto HTTP estándar para la aplicación web

### Variables de Personalización
- **CUSTOM_HEADER**: Título principal que se muestra en la página
  - Valor por defecto: `'My Default Containerized Webapp'`
  - Función: Personaliza el encabezado H1 de la página web

- **BG_COLOR**: Color de fondo de la página
  - Valor por defecto: `white`
  - Función: Define el color de fondo del body HTML

- **FONT_COLOR**: Color del texto
  - Valor por defecto: `black`
  - Función: Define el color de los textos H1 y H2

- **CUSTOM_PHOTO**: URL de la imagen a mostrar
  - Valor por defecto: `'https://cdn.pixabay.com/photo/2016/11/21/16/27/laptop-1846277_640.jpg'`
  - Función: Define la imagen que se muestra en la página web

## Ejecución Local con Docker

### 1. Construir la imagen Docker

```bash
docker build -t app-image:1.0 .
```

Puedes cambiar el tag `app-image:1.0` por el nombre y versión que prefieras:

```bash
docker build -t app-image:version .
```

### 2. Ejecutar el contenedor

```bash
docker run --rm -p 80:80 app-image:latest
```

### 3. Ejecutar con variables de entorno personalizadas

```bash
docker run --rm -p 80:80 \
  -e CUSTOM_HEADER="Mi Aplicación Personalizada" \
  -e BG_COLOR="lightblue" \
  -e FONT_COLOR="darkblue" \
  -e CUSTOM_PHOTO="https://example.com/mi-imagen.jpg" \
  app-image:latest
```

### 4. Acceder a la aplicación

Una vez ejecutado el contenedor, abre tu navegador y ve a:
- http://localhost (si usas el puerto 80)
- http://localhost:puerto (si cambias el mapeo de puertos)

## Requisitos

- Docker instalado en tu sistema
- Cuenta en Docker Hub (para subir imágenes)
- Python 3.7+ (si ejecutas localmente sin Docker)