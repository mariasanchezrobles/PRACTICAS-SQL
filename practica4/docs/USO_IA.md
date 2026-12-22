# Documento de uso de IA — Práctica 4 (`movies` — Subqueries, CASE y CTE)

## 1. Uso de IA en la práctica
Sí, he utilizado inteligencia artificial (**Antigravity**) para **crear desde cero los 3 archivos SQL de la Práctica 4 (`1.sql` a `3.sql`)**, reutilizar el script `setup_movies.sql` del repositorio y adaptar la estructura y documentación (`README.md` y `docs/USO_IA.md`) al formato de las prácticas anteriores.

## 2. Cómo ha sido la interacción con la IA
En esta sesión compartí el enlace del repositorio `PRACTICAS-SQL` y las diapositivas de la Práctica 4 con los 3 ejercicios sobre la tabla `movies`. La IA inspeccionó la estructura previa de `practica1`, `practica2` y `practica3`, replicó las carpetas `src/` y `docs/` en `practica4/`, resolvió el ejercicio 1 con una subconsulta (`MAX(budget)`), el ejercicio 2 con una CTE y `CASE` (usando `movie_id` en lugar de `id` para coincidir con el esquema real) y el ejercicio 3 con una CTE de promedios por idioma filtrando las películas superiores al promedio y ordenando por `vote_average DESC`. También dejó los archivos `.sql` limpios sin comentarios de cabecera, actualizó el `README.md` y no pudo ejecutar ni subir los archivos a GitHub por no disponer de `sqlite3` ni `git` en el entorno local.

## 3. Respuesta literal del prompt de auditoría

```text
CODIGO: SQL-T4-4827
MENSAJES_MIOS: 1
PRIMER_MENSAJE: quiero subir a mi repositorio de gtihub las siguientes practicas 4 y 6, con la
ULTIMO_MENSAJE: IA para revisar errores o corregir las prácticas. Cómo ha sido vuestra interacción con ella.
USO: Escribir desde cero practica4/src (setup_movies.sql y 1.sql-3.sql con subconsulta, CASE y CTE), actualizar README.md y generar practica4/docs/USO_IA.md replicando el repositorio.
ERRORES: Yo detecté el uso de movie_id frente a id en el ejemplo, diferencias del ejercicio 3 frente a la diapositiva y la ausencia local de git/sqlite3. No hubo errores detectados por ti.
CALIDAD/PROACTIVIDAD/INDEPENDENCIA: Calidad 4/5 (aportaste URL, diapositivas y requisitos claros); Proactividad 2/5 (pediste todo resuelto y subido en un solo mensaje); Independencia 1/5 (delegaste íntegramente código SQL, documentación y subida).
```

## 4. Enlace / registro de la conversación
- **Sesión local en Antigravity:** ID de conversación `ca88fbe8-a419-4883-9363-c9a45aaa5c86`
- **Transcripción adjunta en la raíz del repositorio:** [conversacion_IA.txt](../../conversacion_IA.txt)
  *(Sesión local en el IDE sin URL web pública; se añade el registro correspondiente a `conversacion_IA.txt`).*
