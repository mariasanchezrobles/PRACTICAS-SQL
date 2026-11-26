# Documento de uso de IA — Práctica 3 (`movies` avanzado)

## 1. Uso de IA en la práctica
Sí, he utilizado inteligencia artificial (**Antigravity / Gemini**) para **crear desde cero los 6 archivos de consultas (`1.sql` a `6.sql`) y el script `setup_movies.sql`**, revisar errores de compatibilidad horaria entre MySQL y SQLite y validar los resultados en VS Code.

## 2. Cómo ha sido la interacción con la IA
En esta sesión proporcioné las diapositivas y los 6 enunciados de la Práctica 3. La IA identificó columnas de `movies` no mostradas en los ejemplos (`production_countries`, `production_companies`, `vote_count`, `original_title`), adaptó la extracción de hora del ejercicio 3 (`strftime('%H:%M', release_date)` en SQLite frente a `HOUR()` de MySQL, usando `OR` con paréntesis para el tramo nocturno `22:00`–`05:00`), implementó ordenación múltiple, `COALESCE` y filtro `"España"`, probó las consultas en SQLite y dejó solo el SQL limpio en cada archivo.

## 3. Respuesta literal del prompt de auditoría

```text
CODIGO: SQL-T4-4827
MENSAJES_MIOS: 24
PRIMER_MENSAJE: Actúa como un profesor experto en SQL y como desarrollador que trabaja directamente sobre mi
ULTIMO_MENSAJE: cambiarlo en vs code, vuelveme a poner el codigo para subir el cambio a github
USO: Escribir desde cero setup_movies.sql y 6 consultas (1.sql-6.sql) con ORDER BY, AND/OR, horario nocturno japonés, COALESCE y filtro España; probar en SQLite y quitar comentarios.
ERRORES: Yo detecté columnas ausentes en diapositivas (production_countries, production_companies, vote_count, original_title), incompatibilidad HOUR() (MySQL) frente a strftime() (SQLite) y error de usar BETWEEN nocturno. Tú pediste estructura y docs separados.
CALIDAD/PROACTIVIDAD/INDEPENDENCIA: Calidad 4/5 (aportaste apuntes completos delegando la resolución); Proactividad 3/5 (ajustaste estructura de entrega, README y docs); Independencia 1/5 (no redactaste consultas ni comandos por tu cuenta).
```

## 4. Enlace / registro de la conversación
- **Sesión local en VS Code (Antigravity):** ID de conversación `fda91bb8-faf1-4bfd-bfdc-fe1ed35bc902`
- **Transcripción completa adjunta en la raíz del repositorio:** [conversacion_IA.txt](../../conversacion_IA.txt)
  *(Sesión local en el IDE sin URL web pública; se adjunta la transcripción completa exportada).*
