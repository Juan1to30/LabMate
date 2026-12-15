# Guía: cómo hacer un push en GitHub

Esta guía explica cómo subir tus cambios de tu ordenador al repositorio compartido de LabMate.

## Conceptos básicos

- **Repositorio**: la carpeta del proyecto que Git vigila y guarda el historial de cambios.
- **Commit**: una versión guardada en tu historial local, con un mensaje que explica el cambio.
- **Push**: enviar tus commits al repositorio de GitHub para que los demás los vean.
- **Pull**: traer a tu ordenador los cambios que han subido tus compañeros.

Flujo general: **editar → ver (status) → preparar (add) → guardar (commit) → subir (push)**.

## Antes de empezar

Abre PowerShell dentro de la carpeta del proyecto:

1. Abre el explorador de archivos y entra en la carpeta `LabMate`.
2. Haz clic en la barra de direcciones, escribe `powershell` y pulsa Enter.

## Paso 1: ver qué has cambiado

```powershell
git status
```

- **modified**: archivos existentes que has cambiado.
- **untracked**: archivos nuevos que Git todavía no sigue.
- Si no sale nada, no tienes cambios pendientes.

## Paso 2: traer los cambios del equipo

```powershell
git pull
```

Hazlo siempre antes de subir. Así evitas conflictos con el trabajo de tus compañeros.

## Paso 3: preparar los archivos (add)

Añade solo los archivos que quieres subir:

```powershell
git add ruta/del/archivo
```

Para añadir todos los cambios:

```powershell
git add .
```

Usa `git add .` solo después de revisar `git status`, para no subir archivos por error.

## Paso 4: guardar el commit

```powershell
git commit -m "Descripción corta del cambio"
```

El mensaje debe explicar qué has hecho, por ejemplo: `Añade guía de push`.

La primera vez, Git puede pedirte tu nombre y correo. Configúralos una vez (usa tus datos):

```powershell
git config --global user.name "Tu nombre"
```

```powershell
git config --global user.email "tu-correo@ejemplo.com"
```

## Paso 5: subir al repositorio (push)

```powershell
git push
```

Esto envía tus commits a GitHub (rama `main`).

La primera vez, GitHub pedirá que inicies sesión. Usa el navegador o un token de acceso personal. La contraseña normal ya no funciona. No compartas tokens con nadie.

## Errores típicos

- **`rejected ... fetch first`**: alguien subió cambios antes que tú. Ejecuta `git pull` y después `git push`.
- **Conflicto tras `git pull`**: Git marca las zonas en conflicto dentro de los archivos. Edítalas, después usa `git add` sobre esos archivos y `git commit`.
- **`nothing to commit`**: no hay cambios que guardar. Revisa con `git status`.

## Comprobar que todo ha llegado

Entra en la página del repositorio en GitHub y comprueba que aparecen tus cambios en `main`.
