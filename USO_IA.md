# Documento de uso de IA — Prácticas de SQL (Tema 4)

## 1. Uso de IA en las prácticas
Sí, he utilizado inteligencia artificial (**Antigravity / Gemini**) durante el desarrollo de las tres prácticas de SQL, tanto para **crear desde cero la estructura y los archivos SQL** como para **revisar, adaptar y verificar errores** de compatibilidad entre los apuntes de clase (MySQL) y mi entorno local en Visual Studio Code (SQLTools con SQLite).

## 2. Cómo ha sido la interacción con la IA
La interacción se desarrolló en una única sesión guiada paso a paso:
1. Le proporcioné los enunciados y apuntes de las tres prácticas (Práctica 1 sobre `ParaiZooHuesped`, y Prácticas 2 y 3 sobre `movies`), junto con capturas de pantalla de mi VS Code y de la pizarra con la estructura de entrega en GitHub.
2. La IA detectó diferencias de sintaxis entre MySQL y SQLite (y columnas de `movies` no mostradas en las diapositivas), organizó el repositorio `Entrega1/` con `.gitignore`, `README.md` y las carpetas `practica1/`, `practica2/` y `practica3/` (`src/`, `data/`, `docs/`), y pobló las bases de datos SQLite locales para comprobar todas las consultas.
3. En la fase final me guió con los comandos de terminal para autenticar GitHub CLI, reorganizar el `README.md` de entrega y subir el repositorio público `PRACTICAS-SQL`.

## 3. Respuesta literal del prompt de auditoría

```text
CODIGO: SQL-T4-4827
MENSAJES_MIOS: 20
PRIMER_MENSAJE: Actúa como un profesor experto en SQL y como desarrollador que trabaja directamente sobre mi
ULTIMO_MENSAJE: quién los detectó, yo o tú) CALIDAD/PROACTIVIDAD/INDEPENDENCIA: (cada uno 1-5 con una frase justificada) HAZMELO
USO: Escribir desde cero carpetas, 21 ejercicios SQL, setup_movies.sql, .gitignore y README.md; poblar bases SQLite, probar consultas y guiarte en Git/GitHub.
ERRORES: Yo detecté incompatibilidad MySQL vs SQLite, columnas faltantes de movies, pestaña .session.sql con INSERT mezclado, rutas personales en README y respuesta usuario/contraseña ante (Y/n). Tú pediste la estructura GitHub de pizarra y rehacer la conexión nueva.
CALIDAD/PROACTIVIDAD/INDEPENDENCIA: Calidad 4/5 (aportaste apuntes completos y requisitos claros, delegando todo); Proactividad 3/5 (ajustaste estructura de entrega y revisaste README, aunque pediste ejecutar todo); Independencia 1/5 (no escribiste SQL ni comandos Git propios; pediste cada paso hecho).
```

## 4. Enlace / registro de la conversación
- **Sesión local en VS Code (Antigravity):** ID de conversación `fda91bb8-faf1-4bfd-bfdc-fe1ed35bc902`
- **Transcripción adjunta:** [conversacion_IA.txt](conversacion_IA.txt)
  *(Nota: esta sesión se realizó en local dentro del IDE VS Code / Antigravity, por lo que no dispone de URL web pública; se adjunta la transcripción completa exportada en `conversacion_IA.txt`).*
