# GameZone

App de juegos para iPhone hecha con Swift y UIKit, 100% por código y con arquitectura MVC.

## Qué incluye

- Registro, inicio de sesión y sesión persistente
- Catálogo con buscador, filtros y favoritos
- 6 juegos: 4 trivias, memorama y adivina el número
- Récords e historial por usuario

## Cómo correrla

1. Abre `GameZone.xcodeproj` en Xcode.
2. Presiona Cmd + R.
3. Entra con la cuenta de prueba: usuario `demo`, contraseña `gamer123`.

Las pruebas de los modelos se corren con Cmd + U.

## Estructura

- `Models`: datos, reglas de los juegos y guardado en el dispositivo
- `Views`: solo lo que se ve
- `Controllers`: conectan los modelos con las vistas y llevan la navegación
