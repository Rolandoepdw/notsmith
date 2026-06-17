---
title: Feature — Auth y Backup
description: Autenticación con Google y backup en Google Drive
---

# 10 — Feature: Auth y Backup

## Responsabilidades

- **Autenticación con Google** (Google Sign-In)
- **Perfil de usuario** (foto de Google, email, display name)
- **Backup de la DB** en Google Drive
- **Restaurar backup** desde Google Drive

## Pantallas

### Login Page

Pantalla inicial si el usuario no está autenticado:

```
┌──────────────────────────────────┐
│                                  │
│         🔨 Notsmith              │
│    Forja tus lecciones           │
│                                  │
│    ┌──────────────────────────┐  │
│    │  🔵 Continuar con Google │  │
│    └──────────────────────────┘  │
│                                  │
│    Sin conexión? Usar offline    │
│                                  │
└──────────────────────────────────┘
```

- Botón "Continuar con Google" → Google Sign-In flow
- Opción "Usar offline" → entrar sin cuenta (funcionalidad limitada)
- La foto de perfil de Google se muestra en el avatar del header

### Settings — Sección Backup

En la pantalla de settings, nueva sección:

```
┌──────────────────────────────────┐
│  ☁️ Backup                       │
│                                  │
│  Último backup: Hoy, 10:42 AM   │
│  Tamaño: 2.4 MB                  │
│                                  │
│  [📤 Crear Backup]               │
│  [📥 Restaurar Backup]           │
│                                  │
│  ☁️ Google Drive                 │
│  Conectado como: user@gmail.com  │
│  [Desconectar]                   │
│                                  │
└──────────────────────────────────┘
```

## Flujo de Autenticación

```
1. Usuario pulsa "Continuar con Google"
2. Google Sign-In flow (native)
3. Obtener: id, email, displayName, photoUrl
4. Guardar/actualizar en tabla `users`
5. Navegar a Home
```

## Flujo de Backup

```
1. Usuario pulsa "Crear Backup"
2. Exportar DB SQLite a archivo temporal
3. Comprimir (ZIP)
4. Subir a Google Drive (carpeta "Notsmith Backups")
5. Registrar en tabla `backups`
6. Mostrar confirmación
```

## Flujo de Restaurar

```
1. Usuario pulsa "Restaurar Backup"
2. Listar backups disponibles (de Google Drive + tabla `backups`)
3. Usuario selecciona uno
4. Descargar de Google Drive
5. Descomprimir
6. Reemplazar DB local
7. Recargar app
```

## Packages necesarios

| Package | Uso |
|---|---|
| `google_sign_in` | Autenticación con Google |
| `googleapis` | Google Drive API |
| `googleapis_auth` | Auth para Google APIs |
| `extension_discovery` | Discovery de APIs |

## Permisos

### Android (`AndroidManifest.xml`)
```xml
<!-- Google Sign-In -->
<!-- No special permission needed, handled by the library -->

<!-- Internet (for Google APIs) -->
<uses-permission android:name="android.permission.INTERNET" />
```

### Google Cloud Console
- Crear proyecto en Google Cloud Console
- Habilitar Google Drive API
- Configurar OAuth 2.0 consent screen
- Crear credenciales OAuth (Android)
- Descargar `google-services.json`

## Modelo de Datos

Ver `02-arquitectura.md` — tablas `users` y `backups`.

## Consideraciones

- **Offline-first:** La app funciona sin cuenta. El backup es opcional.
- **Privacidad:** Solo se accede a `email`, `profile`, y `drive.file` scope (solo archivos creados por la app)
- **Seguridad:** El token de Google se maneja internamente por `google_sign-In`. No almacenamos passwords.
- **Multi-dispositivo:** Los backups permiten migrar entre dispositivos (post-MVP)
