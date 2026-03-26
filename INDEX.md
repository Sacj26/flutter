# 📚 ÍNDICE MAESTRO - Merko

Bienvenido a **Merko**, tu aplicación Flutter completa para vender en tu conjunto residencial.

## 📂 Estructura de Carpetas

```
Merko/
├── 📄 pubspec.yaml                ← Dependencias y configuración
├── 📄 analysis_options.yaml        ← Reglas de análisis de código
├── 📄 .gitignore                  ← Archivos a ignorar en git
│
├── 📂 lib/                        ← Código Dart principal
│   ├── main.dart                  ← Punto de entrada (main)
│   ├── 📂 models/
│   │   └── product.dart           ← Clases: Product, CartItem
│   ├── 📂 providers/
│   │   └── cart_provider.dart     ← Gestión de estado (Provider)
│   ├── 📂 screens/
│   │   ├── home_screen.dart       ← Catálogo + filtros
│   │   ├── cart_screen.dart       ← Carrito de compras
│   │   └── checkout_screen.dart   ← Formulario de pago
│   └── 📂 widgets/
│       └── product_card.dart      ← Componente tarjeta
│
├── 📄 README.md                   ← Documentación principal
├── 📄 QUICKSTART.md               ← Guía rápida de inicio
├── 📄 MOCKUPS.md                  ← Mockups visuales de pantallas
├── 📄 EXTENSIONS.md               ← Ideas para extender el app
├── 📄 TESTING.md                  ← Guía de pruebas
├── 📄 .env.example                ← Variables de configuración
└── 📄 INDEX.md                    ← Este archivo
```

---

## 🚀 Inicio Rápido

### Paso 1: Instalar Dependencias
```bash
cd C:\Users\innovacion\Desktop\Merko
flutter pub get
```

### Paso 2: Ejecutar la App
```bash
flutter run
```

### Paso 3: Ver Documentación
- 📖 [README.md](README.md) - Documentación completa
- ⚡ [QUICKSTART.md](QUICKSTART.md) - Guía de inicio rápido
- 🎨 [MOCKUPS.md](MOCKUPS.md) - Diseño visual
- 🚀 [EXTENSIONS.md](EXTENSIONS.md) - Cómo extender

---

## 📋 Checklist de Componentes

### ✅ Implementado

- [x] Catálogo de 8 productos
- [x] Sistema de filtrado por categorías
- [x] Carrito de compras con Provider
- [x] Agregar/eliminar productos
- [x] Cálculo automático de totales
- [x] Formulario de checkout
- [x] Validación de datos
- [x] Métodos de pago (Efectivo, Transferencia)
- [x] Diálogo de confirmación
- [x] Interfaz responsiva
- [x] Badge de cantidad en carrito
- [x] SnackBar de notificaciones
- [x] Análisis de código
- [x] Documentación completa

### 🔄 Opcional/Futuro

- [ ] Autenticación de usuarios
- [ ] Base de datos (Hive, Firebase)
- [ ] Imágenes reales de productos
- [ ] Calificaciones de productos
- [ ] Historial de pedidos
- [ ] Notificaciones WhatsApp
- [ ] Integración de pagos real
- [ ] Sistema de cupones/descuentos
- [ ] Dark mode
- [ ] Múltiples idiomas

---

## 📱 Pantallas Principales

### 1. **Home Screen** (Catálogo)
- Muestra 8 productos en grid 2x4
- Filtrado por 5 categorías
- Botón para agregar al carrito
- Badge actualizado en tiempo real

**Archivo**: `lib/screens/home_screen.dart`

### 2. **Cart Screen** (Carrito)
- Lista de productos seleccionados
- Controles +/- para cantidades
- Eliminar productos
- Total actualizado automáticamente
- Botón para proceder al pago

**Archivo**: `lib/screens/cart_screen.dart`

### 3. **Checkout Screen** (Pago)
- Formulario con validación
- Datos de entrega (nombre, teléfono, dirección)
- Selección de método de pago
- Resumen de compra
- Confirmación con diálogo

**Archivo**: `lib/screens/checkout_screen.dart`

### 4. **Product Card** (Componente)
- Imagen placeholder
- Nombre y descripción del producto
- Precio formateado
- Botón agregar/confirmado

**Archivo**: `lib/widgets/product_card.dart`

---

## 🎨 Características de Diseño

- **Color Principal**: Azul (#2196F3)
- **Tipografía**: Material Design 3
- **Grid**: 2 columnas en móvil, responsive
- **Espaciado**: Uniforme y coherente
- **Iconografía**: Material Icons
- **Animaciones**: Suaves y rápidas (200-300ms)

---

## 💾 Estado de la App

**Provider** gestiona el estado del carrito:
- `CartProvider.items` - Lista de productos en carrito
- `CartProvider.total` - Total del carrito
- `CartProvider.itemCount` - Número de artículos

---

## 📊 Estructura de Datos

### Product
```dart
class Product {
  int id;              // ID único
  String name;         // Nombre
  String description;  // Descripción
  double price;        // Precio
  String image;        // URL de imagen
  String category;     // Categoría
  int stock;           // Stock disponible
}
```

### CartItem
```dart
class CartItem {
  Product product;     // Producto
  int quantity;        // Cantidad
  double subtotal;     // Total del artículo
}
```

---

## 🔧 Tecnologías Utilizadas

- **Flutter 3.0+**
- **Dart 3.0+**
- **Material Design 3**
- **Provider 6.0** (State Management)
- **Intl** (Formato de moneda - opcional)

---

## 📚 Documentación por Tópico

| Tópico | Archivo | Descripción |
|--------|---------|-------------|
| Inicio | [QUICKSTART.md](QUICKSTART.md) | Cómo empezar |
| Uso | [README.md](README.md) | Guía de uso |
| Diseño | [MOCKUPS.md](MOCKUPS.md) | Mockups visuales |
| Extensión | [EXTENSIONS.md](EXTENSIONS.md) | Cómo extender |
| Testing | [TESTING.md](TESTING.md) | Pruebas |
| Config | [.env.example](.env.example) | Variables |

---

## 🎯 Próximos Pasos Recomendados

### Semana 1: Personalización Básica
1. Cambiar nombre de la app
2. Agregar tus productos reales
3. Cambiar colores a tu marca
4. Probar en dispositivos

### Semana 2: Mejorias Visuales
1. Agregar imágenes de productos
2. Crear logo
3. Personalizar splash screen
4. Ajustar tipografía

### Semana 3: Funcionalidad Avanzada
1. Agregar autenticación
2. Conectar a base de datos
3. Sistema de notificaciones
4. Integración de pagos

### Semana 4: Publicación
1. Crear cuenta en Play Store/App Store
2. Generar APK/IPA
3. Configurar políticas de privacidad
4. Publicar

---

## 🆘 Ayuda Rápida

### ¿Cómo ejecutar?
```bash
flutter run
```

### ¿Cómo agregar un producto?
Ver: `lib/screens/home_screen.dart` - variable `products`

### ¿Cómo cambiar colores?
Ver: `Color(0xFF2196F3)` en archivos y reemplaza

### ¿Cómo agregar autenticación?
Ver: [EXTENSIONS.md](EXTENSIONS.md) - Sección 1

### ¿Cómo agregar base de datos?
Ver: [EXTENSIONS.md](EXTENSIONS.md) - Sección 2

---

## 📞 Información de la App

- **Nombre**: Merko
- **Versión**: 1.0.0
- **Desarrollada con**: Flutter 3.0+
- **Última actualización**: Marzo 2026
- **Estado**: Funcional y lista para usar

---

## 📝 Notas Importantes

- ⚠️ Los productos y precios son ejemplos, personalizalos
- 💾 El carrito se guarda solo en memoria (considera agregar persistencia)
- 🔐 No compartas datos sensibles en repositorios públicos
- 📱 Prueba en real device antes de publicar
- 🎯 Lee las documentaciones antes de hacer cambios

---

## 🎓 Recursos Útiles

- [Flutter Official Docs](https://flutter.dev/docs)
- [Dart Language Guide](https://dart.dev/guides)
- [Material Design](https://material.io)
- [Provider Package](https://pub.dev/packages/provider)

---

**¡Merko está lista para ser personalizada y utilizada! 🚀**

Próximo paso: Abre [QUICKSTART.md](QUICKSTART.md) para comenzar.
