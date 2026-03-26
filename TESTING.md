# 🧪 Guía de Pruebas - Merko

## Pruebas Manuales Recomendadas

### 1. Pantalla de Inicio

- [ ] La app carga correctamente
- [ ] Se muestran todos los 8 productos
- [ ] Los filtros de categoría funcionan
- [ ] El badge del carrito muestra "0" al inicio
- [ ] Se puede agregar productos al carrito
- [ ] El badge incrementa cuando se agregan productos

### 2. Pantalla del Carrito

- [ ] El carrito muestra los productos agregados
- [ ] Los precios están correctos
- [ ] Aumentar cantidad funciona
- [ ] Disminuir cantidad funciona
- [ ] Eliminar producto funciona
- [ ] El total se calcula correctamente
- [ ] Con carrito vacío muestra mensaje
- [ ] Botón "Seguir Comprando" regresa al inicio

### 3. Pantalla de Checkout

- [ ] Validación de nombre (no vacío)
- [ ] Validación de teléfono (no vacío)
- [ ] Validación de dirección (no vacío)
- [ ] Se pueden seleccionar métodos de pago
- [ ] Resume correcto con todos los productos
- [ ] Total coincide con carrito
- [ ] Botón confirmar deshabilitado sin acuerdo
- [ ] Al confirmar se abre diálogo de confirmación

### 4. Confirmación de Pedido

- [ ] Se muestra dialog con confirmación
- [ ] Muestra datos ingresados correctamente
- [ ] Muestra total correcto
- [ ] Mensaje de entrega visible
- [ ] Botón "Volver al Inicio" limpia carrito
- [ ] Carrito vuelve a 0 después de confirmar

### 5. Navegación

- [ ] Home ↔ Carrito funciona
- [ ] Carrito ↔ Checkout funciona
- [ ] Botón atrás (back) funciona en todas pantallas
- [ ] Badge se actualiza en tiempo real

### 6. Diseño

- [ ] App es responsive en diferentes tamaños
- [ ] Colores son consistentes
- [ ] Textos son legibles
- [ ] Iconos están bien posicionados
- [ ] Espaciado es uniforme

---

## Testing Automatizado (Dart Testing)

Crear archivo: `test/widget_test.dart`

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:merko/main.dart';

void main() {
  group('Merko App Tests', () {
    testWidgets('Home screen loads correctly', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      
      expect(find.text('Merko'), findsWidgets);
      expect(find.byIcon(Icons.shopping_cart), findsOneWidget);
    });

    testWidgets('Adding product to cart', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      
      // Buscar botón agregar
      final addButton = find.byIcon(Icons.add).first;
      await tester.tap(addButton);
      await tester.pumpAndSettle();
      
      // Verificar que el badge se actualiza
      expect(find.text('1'), findsWidgets);
    });

    testWidgets('Navigate to cart', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      
      // Agregar producto
      await tester.tap(find.byIcon(Icons.add).first);
      await tester.pumpAndSettle();
      
      // Ir a carrito
      await tester.tap(find.byIcon(Icons.shopping_cart));
      await tester.pumpAndSettle();
      
      expect(find.text('Carrito de Compras'), findsOneWidget);
    });

    testWidgets('Filter by category', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      
      // Encontrar filtro de categoría
      final lacteoFilter = find.text('Lácteos');
      await tester.tap(lacteoFilter);
      await tester.pumpAndSettle();
      
      // Verificar que solo muestra productos de esa categoría
      expect(find.byType(Card), findsWidgets);
    });

    testWidgets('Checkout form validation', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      
      // Agregar producto
      await tester.tap(find.byIcon(Icons.add).first);
      await tester.pumpAndSettle();
      
      // Ir a carrito
      await tester.tap(find.byIcon(Icons.shopping_cart));
      await tester.pumpAndSettle();
      
      // Ir a checkout
      await tester.tap(find.text('Proceder al Pago'));
      await tester.pumpAndSettle();
      
      // Intentar confirmar sin datos
      final confirmButton = find.text('Confirmar Pedido');
      await tester.tap(confirmButton);
      await tester.pumpAndSettle();
      
      // Debe mostrar error de validación
      expect(find.text('Por favor ingresa tu nombre'), findsOneWidget);
    });
  });
}
```

### Ejecutar tests
```bash
flutter test
```

---

## Performance Testing

### Casos a verificar:

1. **Tiempo de carga**
   ```bash
   flutter run --profile
   ```

2. **Uso de memoria**
   - Con carrito vacío: ~50MB
   - Con carrito lleno: ~70MB
   - Con 100+ productos: <150MB

3. **FPS**
   - Scrolling de lista: 60 FPS
   - Navegación: 60 FPS
   - Transiciones: 60 FPS

---

## Checklist de Calidad

### Código
- [ ] No hay errores de análisis (`flutter analyze`)
- [ ] No hay warnings
- [ ] Código formateado correctamente (`flutter format .`)
- [ ] Naming conventions seguidas (camelCase, PascalCase)

### Funcionalidad
- [ ] Todas las pruebas manuales pasan
- [ ] No hay memory leaks
- [ ] No hay crashes reportados
- [ ] Manejo de errores implementado

### Diseño
- [ ] Interfaz consistente
- [ ] Responsive en todas resoluciones
- [ ] Accesibilidad considerada
- [ ] Dark mode considerado (opcional)

### Documentación
- [ ] README.md completo
- [ ] Código comentado en partes complejas
- [ ] Guía de extensión disponible
- [ ] Quickstart escrito

---

## Reportar Bugs

Si encuentras un bug:

1. **Describe el problema**: ¿Qué pasó?
2. **Reproduce**: ¿Cómo reproducirlo?
3. **Resultado esperado**: ¿Qué debería pasar?
4. **Screenshots/video**: Si es posible
5. **Device info**: Modelo, sistema operativo, versión de Flutter

Ejemplo:
```
Título: El carrito no suma correctamente

Descripción:
Al agregar 2 Pan Integral ($3,500 c/u) y 1 Leche ($4,000),
el total muestra $7,500 en lugar de $11,000

Pasos:
1. Home → Agregar Pan x2
2. Agregar Leche x1
3. Ir a carrito
4. Ver total (INCORRECTO: $7,500)

Esperado: $11,000
```

---

**¡Prueba exhaustivamente antes de publicar!** ✅
