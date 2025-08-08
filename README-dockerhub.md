# Flask Containerized Web App

Una aplicación web Flask completamente personalizable mediante variables de entorno.

## Uso Rápido

```bash
docker run -p 80:80 tu-usuario/app-image:latest
```

## Variables de Entorno

| Variable | Descripción | Valor por defecto |
|----------|-------------|-------------------|
| `CUSTOM_HEADER` | Título de la página | `My Default Containerized Webapp` |
| `BG_COLOR` | Color de fondo | `white` |
| `FONT_COLOR` | Color del texto | `black` |
| `CUSTOM_PHOTO` | URL de la imagen | `https://cdn.pixabay.com/...` |

## Ejemplo Personalizado

```bash
docker run -p 80:80 \
  -e CUSTOM_HEADER="Mi App Personalizada" \
  -e BG_COLOR="lightblue" \
  -e FONT_COLOR="darkblue" \
  tu-usuario/app-image:latest
```

## Características

- ✅ Página web dinámica
- ✅ Completamente configurable
- ✅ Muestra hostname del contenedor
- ✅ Imagen Alpine Linux (ligera)
- ✅ Puerto 80 por defecto

## Tags Disponibles

- `latest` - Última versión estable
- `1.0` - Versión específica

Accede en: http://localhost