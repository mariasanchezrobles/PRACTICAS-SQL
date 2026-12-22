# Documento de uso de IA — Práctica 6 (Batería de 20 ejercicios SQL)

## 1. Uso de IA en la práctica
Sí, he utilizado inteligencia artificial (**Antigravity**) para **crear desde cero los 20 archivos SQL de la Práctica 6 (`1.sql` a `20.sql`)** sobre las bases de datos `world`, `crash` y `moviebig`/`movies`, explicar y corregir la consulta con errores del ejercicio 20 y actualizar la documentación del repositorio (`README.md` y `docs/USO_IA.md`).

## 2. Cómo ha sido la interacción con la IA
En esta sesión adjunté el PDF completo de la Práctica 6 (20 ejercicios en tres niveles de dificultad) junto con el enlace del repositorio `PRACTICAS-SQL`. La IA replicó la estructura `practica6/src/` y `practica6/docs/`, redactó las 20 consultas respetando los alias de columna, filtros, criterios de ordenación y redondeos indicados en el enunciado (incluyendo `SUBSTR` sobre `datecrash` con formato `MM/DD/AAAA`, `COUNT(*)` vs `COUNT(flight_number)`, doble CTE en el ejercicio 16, `CASE` en subconsulta `FROM` en el ejercicio 17 y depuración comentada de los 4 errores del ejercicio 20). Las consultas no pudieron ejecutarse localmente al no estar disponibles `sqlite3` ni las bases de datos `world`, `crash` y `moviebig` en este entorno, por lo que deben validarse contra los resultados esperados del PDF al ejecutarlas en VS Code. Tampoco fue posible hacer `git push` directamente al no estar instalados `git` ni `gh` en el equipo.

## 3. Respuesta literal del prompt de auditoría

```text
CODIGO: SQL-T4-4827
MENSAJES_MIOS: 1
PRIMER_MENSAJE: quiero subir a mi repositorio de gtihub las siguientes practicas 4 y 6, con la
ULTIMO_MENSAJE: IA para revisar errores o corregir las prácticas. Cómo ha sido vuestra interacción con ella.
USO: Escribir desde cero practica6/src (1.sql-20.sql sobre world, crash y movies), actualizar README.md y generar practica6/docs/USO_IA.md siguiendo la estructura del repositorio.
ERRORES: Yo detecté los 4 errores del ejercicio 20 (title sin agrupar, media en WHERE, runtime = NULL y COUNT faltante), el aviso de CONCAT en SQLite antiguo y la falta local de git/sqlite3/BD.
CALIDAD/PROACTIVIDAD/INDEPENDENCIA: Calidad 4/5 (aportaste PDF completo con resultados esperados y URL); Proactividad 2/5 (pediste resolver y subir los 20 ejercicios de una vez); Independencia 1/5 (delegaste todo el código, depuración y documentación).
```

## 4. Enlace / registro de la conversación
- **Sesión local en Antigravity:** ID de conversación `ca88fbe8-a419-4883-9363-c9a45aaa5c86`
- **Transcripción adjunta en la raíz del repositorio:** [conversacion_IA.txt](../../conversacion_IA.txt)
  *(Sesión local en el IDE sin URL web pública; se añade el registro correspondiente a `conversacion_IA.txt`).*
