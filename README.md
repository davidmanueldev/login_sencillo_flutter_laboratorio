# Autenticador Sencillo

Una aplicación Flutter sencilla para autenticación de usuarios con Firebase Authentication.

## Características

- **Registro de usuario**: Crear cuenta con email y contraseña
- **Inicio de sesión**: Autenticación con email y contraseña
- **Pantalla de bienvenida personalizada**: Mensaje de bienvenida con efecto confetti
- **Manejo de sesión**: Estado de sesión persistente
- **Cierre de sesión**: Logout seguro
- **Diseño moderno**: Interfaz limpia con esquema de colores verde

## Colores de la aplicación

- **Color primario**: Verde suave (#90EE90)
- **Color de fondo**: Blanco (#FFFFFF)  
- **Color de acento**: Verde oscuro (#32CD32)
- **Fuente**: Inter (Google Fonts)

## Configuración de Firebase

Para que la aplicación funcione correctamente, necesitas configurar Firebase:

### 1. Crear un proyecto en Firebase
1. Ve a [Firebase Console](https://console.firebase.google.com/)
2. Crea un nuevo proyecto
3. Habilita Authentication con Email/Password

### 2. Configurar la aplicación
1. Instala Firebase CLI: `npm install -g firebase-tools`
2. Instala FlutterFire CLI: `dart pub global activate flutterfire_cli`
3. Ejecuta: `flutterfire configure`
4. Selecciona tu proyecto de Firebase
5. Esto generará automáticamente el archivo `firebase_options.dart` correcto

### 3. Configuración alternativa manual
Si prefieres configurar manualmente, edita el archivo `lib/firebase_options.dart` con tus credenciales de Firebase.

## Instalación

1. Clona este repositorio
2. Ejecuta `flutter pub get`
3. Configura Firebase (ver arriba)
4. Ejecuta `flutter run`

## Estructura del proyecto

```
lib/
├── main.dart                 # Punto de entrada de la app
├── firebase_options.dart     # Configuración de Firebase
├── screens/
│   ├── login_screen.dart     # Pantalla de inicio de sesión
│   ├── register_screen.dart  # Pantalla de registro
│   └── home_screen.dart      # Pantalla de bienvenida
└── services/
    └── auth_service.dart     # Servicio de autenticación
```

## Dependencias principales

- `firebase_core`: ^3.6.0
- `firebase_auth`: ^5.3.1
- `confetti`: ^0.7.0
- `google_fonts`: ^6.2.1

## Uso

1. **Registro**: Los nuevos usuarios pueden crear una cuenta ingresando email y contraseña
2. **Login**: Los usuarios existentes pueden iniciar sesión
3. **Home**: Pantalla de bienvenida personalizada con confetti
4. **Logout**: Cerrar sesión de forma segura

## Características técnicas

- Estado de autenticación reactivo con StreamBuilder
- Validación de formularios
- Manejo de errores de Firebase Auth
- Interfaz responsiva
- Efectos visuales con confetti

## Desarrollo

Para desarrollo local:

```bash
flutter pub get
flutter run
```

Para compilar para producción:

```bash
flutter build apk  # Android
flutter build ios  # iOS
```
