# 🛒 Merko - App de Tienda Local

Aplicación Flutter sencilla y funcional para vender productos en tu conjunto residencial.

## 📋 Características

- ✅ Catálogo de productos clasificados por categorías
- ✅ Sistema de carrito de compras local
- ✅ Filtrado por categorías
- ✅ Formulario de checkout con información de entrega
- ✅ Métodos de pago (Efectivo, Transferencia)
- ✅ Interfaz limpia y moderna
- ✅ Notificaciones y confirmaciones de pedido

## 🏗️ Estructura del Proyecto

```
lib/
├── main.dart                 # Punto de entrada
├── models/
│   └── product.dart         # Modelos de Product y CartItem
├── providers/
│   └── cart_provider.dart   # Estado del carrito con Provider
├── screens/
│   ├── home_screen.dart     # Catálogo de productos
│   ├── cart_screen.dart     # Carrito de compras
│   └── checkout_screen.dart # Formulario de pago
└── widgets/
    └── product_card.dart    # Widget tarjeta de producto
```

## 📱 Pantallas Principales

### 1. Pantalla de Inicio (Home Screen)
```
┌─────────────────────────────┐
│ Merko              [Cart] 3 │
├─────────────────────────────┤
│ [Todos] [Panadería] [Lácteos]
│ [Proteínas] [Bebidas] [...]│
├─────────────────────────────┤
│ ┌────────────┐ ┌────────────┐
│ │  Pan Inte  │ │ Leche Fres │
│ │ Recién h   │ │ 1 Litro    │
│ │  $3500     │ │  $4000     │
│ │  [+ Add]   │ │  [+ Add]   │
│ └────────────┘ └────────────┘
│ ┌────────────┐ ┌────────────┐
│ │   Huevos   │ │ Café Prem  │
│ │ Docena(12) │ │ 500g       │
│ │  $5500     │ │  $12000    │
│ │  [+ Add]   │ │  [+ Add]   │
│ └────────────┘ └────────────┘
└─────────────────────────────┘
```

### 2. Pantalla del Carrito (Cart Screen)
```
┌─────────────────────────────┐
│ Carrito de Compras          │
├─────────────────────────────┤
│ ┌──────────────────────────┐│
│ │[Img] Pan Integral        ││
│ │      $3500               ││
│ │      [−] 2 [+]  $7000 [🗑] │
│ └──────────────────────────┘│
│ ┌──────────────────────────┐│
│ │[Img] Leche Fresca        ││
│ │      $4000               ││
│ │      [−] 1 [+]  $4000 [🗑] │
│ └──────────────────────────┘│
├─────────────────────────────┤
│ Total:           $11,000    │
│ [Proceder al Pago]          │
└─────────────────────────────┘
```

### 3. Pantalla de Checkout
```
┌─────────────────────────────┐
│ Checkout                    │
├─────────────────────────────┤
│ Información de Entrega      │
│ [👤 Nombre Completo     ]   │
│ [☎️ Teléfono             ]   │
│ [📍 Apto/Casa y Bloque   ]   │
│                             │
│ Método de Pago              │
│ ⦿ Efectivo en la entrega    │
│ ○ Transferencia bancaria    │
│                             │
│ ┌───────────────────────────┐│
│ │ Resumen de Tu Compra      ││
│ │ Pan Integral x2  $7,000   ││
│ │ Leche Fresca x1  $4,000   ││
│ │ ─────────────────────────  ││
│ │ Total:          $11,000   ││
│ └───────────────────────────┘│
│ ☐ Acepto términos           │
│ [Confirmar Pedido]          │
└─────────────────────────────┘
```

## 🚀 Cómo Ejecutar

### Requisitos Previos
- Flutter SDK instalado (3.0.0 o superior)
- Un dispositivo emulador o físico

### Pasos
1. **Navega al directorio del proyecto**
   ```bash
   cd C:\Users\innovacion\Desktop\Merko
   ```

2. **Instala las dependencias**
   ```bash
   flutter pub get
   ```

3. **Ejecuta la app**
   ```bash
   flutter run
   ```

## 📦 Productos Predefinidos

La app viene con 8 productos de ejemplo:

| Producto | Categoría | Precio | Stock |
|----------|-----------|--------|-------|
| Pan Integral | Panadería | $3,500 | 20 |
| Leche Fresca | Lácteos | $4,000 | 15 |
| Huevos | Proteínas | $5,500 | 10 |
| Café Premium | Bebidas | $12,000 | 8 |
| Queso Fresco | Lácteos | $8,000 | 12 |
| Yogur Natural | Lácteos | $6,000 | 18 |
| Miel Pura | Condimentos | $10,000 | 6 |
| Aceite de Oliva | Condimentos | $15,000 | 5 |

## 🎨 Paleta de Colores

- **Color Principal**: Azul (#2196F3)
- **Color Secundario**: Blanco
- **Color de Éxito**: Verde
- **Color de Error**: Rojo

## 📝 Funcionalidades Detalladas

### Carrito de Compras
- Agregar productos
- Aumentar/disminuir cantidad
- Eliminar productos
- Cálculo automático de totales
- Badge con número de artículos

### Categorías
- Filtrado dinámico por categoría
- Vista "Todos" para ver todos los productos
- Filtros como chips interactivos

### Checkout
- Validación de formulario
- Selección de método de pago
- Resumen de compra
- Confirmación de pedido
- Horario de entrega predefinido

## 🔧 Personalización

### Para cambiar productos:
Edita `lib/screens/home_screen.dart` en la variable `products`:

```dart
Product(
  id: 1,
  name: 'Tu Producto',
  description: 'Descripción',
  price: 5000,
  image: '',
  category: 'Tu Categoría',
  stock: 10,
),
```

### Para cambiar colores:
Busca `Color(0xFF2196F3)` en los archivos y reemplaza con tu color hex.

### Para cambiar el nombre de la app:
Edita `pubspec.yaml` - `name: tu_app_name`

## 📱 Compatibilidad

- iOS: 11.0+
- Android: 5.0+ (API 21+)

## 🤝 Contribuciones

Este es un proyecto base. ¡Siéntete libre de extenderlo con:
- Integración con base de datos
- Sistema de autenticación
- Integración de pagos real
- Historial de órdenes
- Perfil de usuario
- Imágenes de productos

## 📄 Licencia

MIT License - Usa libremente en tus proyectos

---

**¡Listo para vender en tu condominio! 🎉**
