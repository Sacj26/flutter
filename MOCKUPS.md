# 🎨 Mockups Visuales - Merko

## Diseño del Flujo

```
              ┌─────────────────────────┐
              │   SPLASH / INICIO       │
              │   (Carga la app)        │
              └──────────────┬──────────┘
                             │
                             ▼
         ┌───────────────────────────────────────┐
         │    PANTALLA DE INICIO (HOME SCREEN)    │
         │  - Catálogo de productos              │
         │  - Filtro por categorías              │
         │  - Badge del carrito                  │
         │  - Agregar a carrito                  │
         └────────────┬──────────────────────────┘
                      │
            ├─────────┼─────────┤
            │         │         │
           [Ver]    [Filtrar] [Carrito]
            │         │         │
            └─────────┼─────────┘
                      │
                      ▼
      ┌──────────────────────────────┐
      │  PANTALLA DEL CARRITO        │
      │  - Listar artículos          │
      │  - Ajustar cantidades        │
      │  - Eliminar productos        │
      │  - Ver total                 │
      └────┬─────────────────────────┘
           │
           ├─ [Seguir Comprando] ──→ Vuelve a Home
           │
           └─ [Proceder al Pago] ──→ Checkout
                      │
                      ▼
       ┌──────────────────────────────┐
       │  PANTALLA CHECKOUT           │
       │  - Datos de entrega          │
       │  - Método de pago            │
       │  - Resumen de compra         │
       │  - Confirmar pedido          │
       └────┬─────────────────────────┘
            │
            ▼
       ┌──────────────────────────────┐
       │  CONFIRMACIÓN                │
       │  - Número de orden           │
       │  - Detalles de entrega       │
       │  - Horario de entrega        │
       └────┬─────────────────────────┘
            │
            ▼
          [Volver al Inicio]

```

## Pantalla 1: Home Screen

```
╔═════════════════════════════════════╗
║  Merko              🛒 3             ║  ← AppBar con icono carrito
╠═════════════════════════════════════╣
║  [Todos▼] [Lácteos▼] [Panadería▼]  ║  ← Pills de categorías
║  [Proteínas▼] [Bebidas▼] [...]      ║
╠═════════════════════════════════════╣
║ ┌───────────────────────────────┐   ║
║ │  Pan Integral    │  Leche Fres│   ║
║ │  [Placeholder]   │  [Placehol]│   ║  ← Grid de 2 columnas
║ │                  │            │   ║
║ │  Recién hecho    │  1 Litro   │   ║
║ │  $3500           │  $4000     │   ║
║ │  [➕ Add]        │  [✓ Added] │   ║
║ └───────────────────────────────┘   ║
║                                     ║
║ ┌───────────────────────────────┐   ║
║ │  Huevos Frescos  │  Café Prem│   ║
║ │  [Placeholder]   │  [Placehol]│   ║
║ │                  │            │   ║
║ │  Docena (12)     │  500g      │   ║
║ │  $5500           │  $12000    │   ║
║ │  [➕ Add]        │  [➕ Add]   │   ║
║ └───────────────────────────────┘   ║
║                                     ║
║ ┌───────────────────────────────┐   ║
║ │  Queso Fresco    │  Yogur Nat│   ║
║ │  [Placeholder]   │  [Placehol]│   ║
║ │                  │            │   ║
║ │  400g            │  Pack de 4 │   ║
║ │  $8000           │  $6000     │   ║
║ │  [➕ Add]        │  [➕ Add]   │   ║
║ └───────────────────────────────┘   ║
╚═════════════════════════════════════╝
```

## Pantalla 2: Cart Screen

```
╔═════════════════════════════════════╗
║  Carrito de Compras                 ║  ← Título
╠═════════════════════════════════════╣
║ ┌─────────────────────────────────┐ ║
║ │ [Img] Pan Integral              │ ║
║ │       $3500 c/u                 │ ║  ← Producto 1
║ │       [-] 2 [+]  $7000 [🗑]      │ ║
║ └─────────────────────────────────┘ ║
║ ┌─────────────────────────────────┐ ║
║ │ [Img] Leche Fresca              │ ║
║ │       $4000 c/u                 │ ║  ← Producto 2
║ │       [-] 1 [+]  $4000 [🗑]      │ ║
║ └─────────────────────────────────┘ ║
║ ┌─────────────────────────────────┐ ║
║ │ [Img] Queso Fresco              │ ║
║ │       $8000 c/u                 │ ║  ← Producto 3
║ │       [-] 1 [+]  $8000 [🗑]      │ ║
║ └─────────────────────────────────┘ ║
║                                     ║
╠═════════════════════════════════════╣
║ Total:           $19,000            ║  ← Resumen
║                                     ║
║ ┌──────────────────────────────────┐║
║ │   [Proceder al Pago]             ││  ← Botón principal
║ └──────────────────────────────────┘║
╚═════════════════════════════════════╝
```

## Pantalla 3: Checkout Screen

```
╔═════════════════════════════════════╗
║  Checkout                           ║
╠═════════════════════════════════════╣
║ Información de Entrega              ║
║ ┌──────────────────────────────────┐║
║ │👤 Nombre Completo             ×  ││
║ └──────────────────────────────────┘║
║ ┌──────────────────────────────────┐║
║ │☎️  Teléfono                     ×  ││
║ └──────────────────────────────────┘║
║ ┌──────────────────────────────────┐║
║ │📍 Apto/Casa y Bloque            ×  ││
║ └──────────────────────────────────┘║
║                                     ║
║ Método de Pago                      ║
║ ⦿ Efectivo en la entrega            ║
║ ○ Transferencia bancaria            ║
║                                     ║
║ ┌──────────────────────────────────┐║
║ │ Resumen de Tu Compra             ││
║ │ Pan Integral x2      $7,000      ││
║ │ Leche Fresca x1      $4,000      ││
║ │ Queso Fresco x1      $8,000      ││
║ │ ──────────────────────────────── ││
║ │ Total:               $19,000     ││
║ └──────────────────────────────────┘║
║                                     ║
║ ☐ Acepto términos y condiciones    ║
║                                     ║
║ ┌──────────────────────────────────┐║
║ │  [Confirmar Pedido]              ││
║ └──────────────────────────────────┘║
╚═════════════════════════════════════╝
```

## Pantalla 4: Confirmación (Modal Dialog)

```
╔═════════════════════════════════════╗
║       ✓ Pedido Confirmado           ║
╠═════════════════════════════════════╣
║                                     ║
║  ¡Gracias por tu compra, Juan!     ║
║                                     ║
║  Nombre:  Juan Carlos              ║
║  Teléfono: 3001234567              ║
║  Entregas en: Apto 505 Bloque A    ║
║  Pago: Efectivo                     ║
║                                     ║
║  Total: $19,000                     ║
║                                     ║
╠═════════════════════════════════════╣
║  📦 Tu pedido será entregado       ║
║  mañana entre 7:00 AM y 9:00 AM   ║
╠═════════════════════════════════════╣
║  [Volver al Inicio]                ║
╚═════════════════════════════════════╝
```

## Colores Utilizados

```
┌─────────────────────────────────┐
│ PALETA DE COLORES               │
├─────────────────────────────────┤
│ 🔵 Azul Principal    #2196F3   │  ← AppBar, botones
│ ⚪ Blanco            #FFFFFF   │  ← Fondos, textos
│ ⚫ Gris Claro        #F5F5F5   │  ← Fondos secundarios
│ 🟢 Verde             #4CAF50   │  ← Estados activos
│ 🔴 Rojo              #F44336   │  ← Badge, errores
│ 🟡 Ámbar             #FFC107   │  ← Calificaciones
│ 🟣 Gris Medio        #9E9E9E   │  ← Textos secundarios
└─────────────────────────────────┘
```

## Responsividad

La app está diseñada para:
- ✅ Mobiles (375px - 600px)
- ✅ Tablets (600px - 1200px)
- ✅ Grid adaptable (2 columnas en móvil, 3-4 en tablet)
- ✅ Textos escalables

## Animaciones

- Transiciones entre pantallas: Smooth (300ms)
- Agregar a carrito: SnackBar (1.5s)
- Cambio de categoría: Fade (200ms)
- Badge del carrito: Pulso visual

---

**Mockups creados con 100% de fidelidad visual para desarrollo** ✨
