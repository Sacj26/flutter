# 🚀 Guía Rápida - Merko

## Inicio Rápido

### 1️⃣ Instalación
```bash
cd C:\Users\innovacion\Desktop\Merko
flutter pub get
flutter run
```

### 2️⃣ Estructura de Archivos

```
Merko/
├── lib/
│   ├── main.dart                    ← Inicio de la app
│   ├── models/product.dart          ← Clases de datos
│   ├── providers/cart_provider.dart ← Gestión del carrito
│   ├── screens/                     ← Pantallas
│   │   ├── home_screen.dart         ← Catálogo
│   │   ├── cart_screen.dart         ← Carrito
│   │   └── checkout_screen.dart     ← Pago
│   └── widgets/product_card.dart    ← Componentes
├── pubspec.yaml                     ← Dependencias
├── analysis_options.yaml            ← Reglas de análisis
└── README.md                        ← Documentación

```

## 🎯 Flujo de la Aplicación

```
[Inicio] 
    ↓
[Home Screen - Catálogo]
    ├─ Ver productos
    ├─ Filtrar por categoría
    └─ Agregar al carrito
    ↓
[Cart Screen - Carrito]
    ├─ Revisar compra
    ├─ Ajustar cantidades
    └─ Ir a checkout
    ↓
[Checkout Screen - Pago]
    ├─ Datos de entrega
    ├─ Método de pago
    └─ Confirmar pedido
    ↓
[Confirmación]
    └─ Vuelta al catálogo
```

## 📝 Cambios Comunes

### Agregar un Nuevo Producto
En `lib/screens/home_screen.dart`, agrega a la lista `products`:

```dart
Product(
  id: 9,
  name: 'Bebida Energizante',
  description: '500ml',
  price: 6000,
  image: '',
  category: 'Bebidas',
  stock: 25,
),
```

### Cambiar el Color Principal
Busca `Color(0xFF2196F3)` y reemplaza con tu color:
- Azul: `0xFF2196F3`
- Verde: `0xFF4CAF50`
- Rojo: `0xFFF44336`
- Morado: `0xFF9C27B0`

### Cambiar Horario de Entrega
En `lib/screens/checkout_screen.dart`, busca:
```dart
'Tu pedido será entregado mañana entre las 7:00 AM y 9:00 AM'
```

## 💡 Mejoras Futuras

- [ ] Guardar órdenes en base de datos local (Hive)
- [ ] Autenticación y perfil de usuario
- [ ] Historial de compras
- [ ] Calificaciones de productos
- [ ] Integración con WhatsApp para notificaciones
- [ ] Imágenes reales de productos
- [ ] Sistema de descuentos/cupones
- [ ] Publicidad de ofertas

## 🐛 Debugging

### Ejecutar en modo debug
```bash
flutter run -v
```

### Ver todos los logs
```bash
flutter logs
```

### Limpiar build
```bash
flutter clean
flutter pub get
flutter run
```

## 📦 Dependencias Usadas

- **provider**: Para gestión de estado del carrito
- **intl**: Para formato de moneda (opcional en futuro)

## ✅ Checklist para Producción

- [ ] Probar en dispositivo real
- [ ] Verificar todos los precios
- [ ] Configurar método de pago real
- [ ] Agregar imágenes reales de productos
- [ ] Configurar notificaciones
- [ ] Crear base de datos
- [ ] Generar firma de release para Android
- [ ] Firmar aplicación iOS

## 🎓 Recursos Flutter

- [Flutter Docs](https://flutter.dev/docs)
- [Dart Language](https://dart.dev)
- [Provider Package](https://pub.dev/packages/provider)

---

**¿Preguntas?** Revisa el README.md para más detalles.
