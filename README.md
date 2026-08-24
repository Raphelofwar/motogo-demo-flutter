# 🏍️ MotoGo Demo

## Aplicación móvil de transporte en motocicleta (Prototipo)

MotoGo es una demostración funcional de una aplicación móvil de movilidad urbana basada en transporte en motocicleta.

Este proyecto fue desarrollado como una prueba de concepto enfocada en experiencia de usuario, navegación, diseño visual y simulación de un flujo completo de solicitud de viajes.

> ⚠️ Este proyecto es una DEMO.  
> No representa una aplicación comercial en producción ni utiliza servicios reales de ubicación, pagos o conductores.

---

# 🚀 Funcionalidades

## Usuario

✅ Pantalla Splash animada con identidad MotoGo  
✅ Inicio de sesión simulado  
✅ Registro de usuario simulado  
✅ Inicio principal de la aplicación  
✅ Selección de destino  
✅ Visualización de ubicación simulada  
✅ Selección de conductores disponibles  
✅ Confirmación de viaje  
✅ Seguimiento de viaje activo  
✅ Finalización del viaje  
✅ Sistema de calificación  
✅ Historial de viajes  
✅ Conductores favoritos  
✅ Perfil de usuario  

---

# 🎨 Diseño

La aplicación utiliza un diseño moderno inspirado en plataformas actuales de movilidad:

- Tarjetas con bordes redondeados
- Diseño limpio y minimalista
- Animaciones suaves
- Navegación inferior
- Componentes reutilizables
- Identidad visual propia MotoGo

---

# 🛠️ Tecnologías utilizadas

## Frontend Mobile

- Flutter
- Dart
- Material Design 3

## Arquitectura

- Separación por capas:
  - Models
  - Screens
  - Widgets
  - Data
  - Theme

---

# 📂 Estructura del proyecto
lib/

├── data/
│ ├── drivers_data.dart
│ ├── rides_data.dart
│ └── users_data.dart

├── models/
│ ├── driver.dart
│ ├── ride.dart
│ └── rating.dart

├── screens/
│ ├── home_screen.dart
│ ├── login_screen.dart
│ ├── profile_screen.dart
│ ├── ride_active_screen.dart
│ └── history_screen.dart

├── widgets/
│ ├── motogo_logo.dart
│ ├── driver_card.dart
│ └── trip_card.dart

└── theme/
├── app_colors.dart
├── app_theme.dart
└── app_text_styles.dart


---

# 📱 Estado del proyecto

Versión:
1.0.0 Demo

Estado:


✅ Prototipo funcional
✅ Flujo completo de usuario
✅ Preparado para demostración


---

# Próximas mejoras posibles

- Integración Google Maps real
- GPS en tiempo real
- Backend de usuarios
- Sistema real de pagos
- Panel administrativo
- Notificaciones push
- Chat usuario-conductor

---

# Autor

Desarrollado como proyecto demostrativo de Flutter.

Created by Rafael Gutierrez