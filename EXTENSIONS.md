# 🚀 Guía de Extensiones - Merko

Esta guía te muestra cómo extender la app con nuevas funcionalidades.

## 1. Sistema de Autenticación

### Agregar Login/Registro

```dart
// lib/screens/login_screen.dart
class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    // TODO: Implementar autenticación
    Navigator.of(context).pushReplacementNamed('/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Contraseña',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _login,
              child: const Text('Ingresar'),
            ),
          ],
        ),
      ),
    );
  }
}
```

## 2. Base de Datos Local (Hive)

### Instalación
```yaml
# pubspec.yaml
dependencies:
  hive: ^2.0.0
  hive_flutter: ^1.1.0

dev_dependencies:
  hive_generator: ^2.0.0
  build_runner: ^2.0.0
```

### Guardar Órdenes
```dart
// lib/models/order.dart
import 'package:hive/hive.dart';

part 'order.g.dart';

@HiveType(typeId: 0)
class Order extends HiveObject {
  @HiveField(0)
  late String id;

  @HiveField(1)
  late String customerName;

  @HiveField(2)
  late double total;

  @HiveField(3)
  late DateTime createdAt;

  @HiveField(4)
  late List<String> items;
}
```

### Acceder al guardar
```dart
// En checkout_screen.dart
void _saveOrder(BuildContext context) {
  final ordersBox = Hive.box<Order>('orders');
  final newOrder = Order()
    ..id = DateTime.now().millisecondsSinceEpoch.toString()
    ..customerName = _nameController.text
    ..total = cart.total
    ..createdAt = DateTime.now()
    ..items = cart.items.map((e) => e.product.name).toList();
  
  ordersBox.add(newOrder);
  cart.clearCart();
}
```

## 3. Notificaciones con WhatsApp

### Usar WhatsApp Business API
```dart
// lib/services/notification_service.dart
import 'package:url_launcher/url_launcher.dart';

class NotificationService {
  static Future<void> sendWhatsAppNotification({
    required String phoneNumber,
    required String message,
  }) async {
    final url = 'https://wa.me/$phoneNumber?text=${Uri.encodeComponent(message)}';
    if (await canLaunch(url)) {
      await launch(url);
    }
  }
}
```

## 4. Imágenes de Productos

### Con Firebase Storage
```yaml
dependencies:
  firebase_core: ^2.0.0
  firebase_storage: ^11.0.0
  cached_network_image: ^3.2.0
```

```dart
// lib/widgets/product_card.dart (modificado)
import 'package:cached_network_image/cached_network_image.dart';

// Reemplazar el container gris:
CachedNetworkImage(
  imageUrl: product.image,
  placeholder: (context, url) => 
    const CircularProgressIndicator(),
  errorWidget: (context, url, error) => 
    Icon(Icons.image_not_supported),
  height: 120,
  fit: BoxFit.cover,
)
```

## 5. Sistema de Calificaciones

```dart
// lib/models/product.dart (agregar)
class Product {
  // ... campos existentes ...
  double rating; // 0-5
  int reviewCount;
}
```

```dart
// lib/widgets/product_card.dart (agregar a la tarjeta)
Row(
  children: [
    Icon(Icons.star, color: Colors.amber, size: 16),
    const SizedBox(width: 4),
    Text('${product.rating} (${product.reviewCount})', 
      style: const TextStyle(fontSize: 12),
    ),
  ],
)
```

## 6. Descuentos y Cupones

```dart
// lib/models/coupon.dart
class Coupon {
  final String code;
  final double discountPercent;
  final bool isActive;
  final DateTime expiryDate;

  Coupon({
    required this.code,
    required this.discountPercent,
    this.isActive = true,
    required this.expiryDate,
  });
}
```

```dart
// lib/providers/cart_provider.dart (agregar)
class CartProvider extends ChangeNotifier {
  String? appliedCoupon;
  
  double getDiscount() {
    // Lógica de descuento
    return 0.0;
  }
}
```

## 7. Historial de Compras

```dart
// lib/screens/order_history_screen.dart
class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mis Compras')),
      body: FutureBuilder(
        future: _loadOrders(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const CircularProgressIndicator();
          }
          
          final orders = snapshot.data as List;
          return ListView.builder(
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order = orders[index];
              return ListTile(
                title: Text('Orden #${order.id}'),
                subtitle: Text('\$${order.total}'),
                trailing: Text(order.createdAt.toString()),
              );
            },
          );
        },
      ),
    );
  }

  Future<List> _loadOrders() async {
    // TODO: Cargar de base de datos
    return [];
  }
}
```

## 8. Push Notifications (FCM)

```yaml
dependencies:
  firebase_messaging: ^14.0.0
```

```dart
// lib/main.dart
import 'package:firebase_messaging/firebase_messaging.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print('Handling a background message: ${message.messageId}');
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  FirebaseMessaging.instance.subscribeToTopic('merko_offers');
  
  runApp(const MyApp());
}
```

## 9. Analytics

```yaml
dependencies:
  firebase_analytics: ^10.0.0
```

```dart
// lib/services/analytics.dart
import 'package:firebase_analytics/firebase_analytics.dart';

class AnalyticsService {
  static final _analytics = FirebaseAnalytics.instance;

  static Future<void> logAddToCart(String productName, double price) {
    return _analytics.logAddToCart(
      currency: 'COP',
      items: [
        AnalyticsEventItem(
          itemName: productName,
          price: price,
        ),
      ],
    );
  }

  static Future<void> logPurchase(double value) {
    return _analytics.logPurchase(
      currency: 'COP',
      value: value,
    );
  }
}
```

## 10. API Backend (Ejemplo con Dio)

```yaml
dependencies:
  dio: ^5.0.0
```

```dart
// lib/services/api_service.dart
import 'package:dio/dio.dart';

class ApiService {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://tuapi.com/api',
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 3),
    ),
  );

  static Future<List<Product>> getProducts() async {
    try {
      final response = await _dio.get('/products');
      return (response.data as List)
          .map((p) => Product.fromJson(p))
          .toList();
    } catch (e) {
      print('Error: $e');
      return [];
    }
  }

  static Future<void> submitOrder(Map<String, dynamic> orderData) async {
    try {
      await _dio.post('/orders', data: orderData);
    } catch (e) {
      print('Error: $e');
    }
  }
}
```

## 🔑 Próximos Pasos Recomendados

1. **Fase 1**: Agregar Login (Semana 1)
2. **Fase 2**: Conectar a Base de Datos (Semana 2)
3. **Fase 3**: Agregar Imágenes Reales (Semana 3)
4. **Fase 4**: Notificaciones WhatsApp (Semana 4)
5. **Fase 5**: Publicar en Play Store/App Store

---

¡Con estos ejemplos puedes extender Merko a una aplicación profesional! 🚀
