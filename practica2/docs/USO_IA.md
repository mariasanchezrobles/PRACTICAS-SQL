# Documento de uso de IA — Práctica 2 (`movies`)

## 1. Uso de IA en la práctica
Sí, he utilizado inteligencia artificial (**Antigravity / Gemini**) para **crear desde cero el script de carga (`setup_movies.sql`) y los 10 archivos de consultas (`1.sql` a `10.sql`)** de la Práctica 2, además de verificar todas las consultas sobre SQLite en VS Code.

## 2. Cómo ha sido la interacción con la IA
En esta sesión compartí el temario y los 10 enunciados de la Práctica 2. La IA detectó que en mi entorno local faltaba la tabla `movies`, generó `setup_movies.sql` con 30 películas de prueba coherentes con los apuntes, escribió las 10 consultas `SELECT` (búsquedas insensibles a mayúsculas con `LOWER`/`LIKE`, filtros de presupuesto, duración `> 120` y `1`–`60` excluyendo `0`, `LENGTH(tagline) > 100` y comparación de fechas en formato ISO frente a `STR_TO_DATE` de MySQL), ejecutó todas en SQLite y luego limpió los comentarios iniciales dejando solo el SQL.

## 3. Respuesta literal del prompt de auditoría

```text
CODIGO: SQL-T4-4827
MENSAJES_MIOS: 24
PRIMER_MENSAJE: Actúa como un profesor experto en SQL y como desarrollador que trabaja directamente sobre mi
ULTIMO_MENSAJE: cambiarlo en vs code, vuelveme a poner el codigo para subir el cambio a github
USO: Escribir desde cero setup_movies.sql (30 películas) y 10 consultas SELECT (1.sql-10.sql) con LOWER/LIKE, LENGTH, fechas ISO y duración, probarlas en SQLite y quitar comentarios.
ERRORES: Yo detecté ausencia de la tabla movies en tu VS Code, diferencia STR_TO_DATE (MySQL) frente a fechas ISO en SQLite y exclusión de runtime = 0. Tú pediste estructura GitHub y quitar notas.
CALIDAD/PROACTIVIDAD/INDEPENDENCIA: Calidad 4/5 (aportaste apuntes y capturas delegando todo); Proactividad 3/5 (revisaste estructura de carpetas y limpieza final); Independencia 1/5 (no escribiste consultas ni comandos por tu cuenta).
```

## 4. Enlace / registro de la conversación
- **Sesión local en VS Code (Antigravity):** ID de conversación `fda91bb8-faf1-4bfd-bfdc-fe1ed35bc902`
- **Transcripción completa adjunta en la raíz del repositorio:** [conversacion_IA.txt](../../conversacion_IA.txt)
  *(Sesión local en el IDE sin URL web pública; se adjunta la transcripción completa exportada).*
