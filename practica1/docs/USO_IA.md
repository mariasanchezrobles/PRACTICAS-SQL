# Documento de uso de IA — Práctica 1 (`ParaiZooHuesped`)

## 1. Uso de IA en la práctica
Sí, he utilizado inteligencia artificial (**Antigravity / Gemini**) para **crear desde cero la estructura y los archivos SQL de la Práctica 1** (`1.sql` a `5.sql`), revisar los datos de los enunciados, probar la tabla en SQLite y adaptar la compatibilidad con VS Code (SQLTools).

## 2. Cómo ha sido la interacción con la IA
En esta sesión entregué los apuntes y los 5 enunciados de la Práctica 1. La IA detectó que los apuntes usaban sintaxis MySQL (`CREATE DATABASE`/`USE`) mientras mi VS Code usaba SQLite, diseñó la tabla `ParaiZooHuesped` (`1.sql`), resolvió las inserciones de Parches (`2.sql`, calculando la fecha `2017-09-20` y pasando `250 g` a `0.25 kg`), Spirit y Perla (`3.sql`, inserción múltiple y `0.5 kg`), Fresa (`4.sql`, `NULL` implícito) y Nilo (`5.sql`, `NULL` explícito), comprobó los 5 registros en SQLite y posteriormente eliminó las notas de cabecera dejando solo el SQL.

## 3. Respuesta literal del prompt de auditoría

```text
CODIGO: SQL-T4-4827
MENSAJES_MIOS: 24
PRIMER_MENSAJE: Actúa como un profesor experto en SQL y como desarrollador que trabaja directamente sobre mi
ULTIMO_MENSAJE: cambiarlo en vs code, vuelveme a poner el codigo para subir el cambio a github
USO: Escribir desde cero ParaiZooHuesped (1.sql-5.sql), calcular nacimiento de Parches, pasar gramos a kilos, usar NULL en Fresa y Nilo, probar en SQLite y quitar comentarios.
ERRORES: Yo detecté incompatibilidad CREATE DATABASE/USE de MySQL frente a tu SQLite, tabla previa en parazoo.db, pestaña .session.sql mezclada y usuario/contraseña ante (Y/n). Tú pediste estructura GitHub y quitar notas.
CALIDAD/PROACTIVIDAD/INDEPENDENCIA: Calidad 4/5 (aportaste enunciados completos delegando todo); Proactividad 3/5 (ajustaste entrega y pediste limpiar notas); Independencia 1/5 (delegaste diseño, ejecución SQLite y comandos Git).
```

## 4. Enlace / registro de la conversación
- **Sesión local en VS Code (Antigravity):** ID de conversación `fda91bb8-faf1-4bfd-bfdc-fe1ed35bc902`
- **Transcripción completa adjunta en la raíz del repositorio:** [conversacion_IA.txt](../../conversacion_IA.txt)
  *(Sesión local en el IDE sin URL web pública; se adjunta la transcripción completa exportada).*
