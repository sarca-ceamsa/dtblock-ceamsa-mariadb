# Changelog

Todos los cambios relevantes de este DTBlock se documentan en este fichero siguiendo [Keep a Changelog](https://keepachangelog.com/es-ES/1.1.0/) y [Versionado Semántico](https://semver.org/lang/es/).

## [1.0.1] - 2026-12-21

### Añadido
- Instrucción `HEALTHCHECK` en `Dockerfile`. 
- Fichero `LICENSE` (Propietaria CEAMSA).
- Ficha oficial `dtblock.json` (estándar v1.1) validada con `.platgdia/validar_ficha.py`.
- Workflow `.github/workflows/dtblock.yml` para validación automática y publicación sin `latest`.

## [1.0.0] - 2026-12-01

### Añadido
- Plantilla de variables de entorno `.env.example` y exclusión de `.env` en `.gitignore`.
- Esquema JSON de registro `opcua_data` en `docs/schemas/opcua_data.schema.json`.
- Ejemplos SQL en `examples/`.
- Pipeline de validación CI en `.github/workflows/ci.yml`.
- Plantilla común de incidencias en `.github/ISSUE_TEMPLATE/bug_report.md`.

### Cambiado
- Declarado usuario no-root (`USER mysql`) en `Dockerfile`.
- Actualizada descripción en `manifest.json` para reflejar almacenamiento genérico de proceso CEAMSA.

### Eliminado
- Eliminado fichero `.env` del control de versiones.
