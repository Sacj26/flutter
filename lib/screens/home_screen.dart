import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';
import '../widgets/product_card.dart';
import 'cart_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategory = 'Todos';
  
  final List<Product> products = [
    Product(
      id: 1,
      name: 'Pan Integral',
      description: 'Recién hecho',
      price: 3500,
      image: '',
      category: 'Panadería',
      stock: 20,
    ),
    Product(
      id: 2,
      name: 'Leche Fresca',
      description: '1 Litro',
      price: 4000,
      image: '',
      category: 'Lácteos',
      stock: 15,
    ),
    Product(
      id: 3,
      name: 'Huevos',
      description: 'Docena (12)',
      price: 5500,
      image: '',
      category: 'Proteínas',
      stock: 10,
    ),
    Product(
      id: 4,
      name: 'Café Premium',
      description: '500g',
      price: 12000,
      image: '',
      category: 'Bebidas',
      stock: 8,
    ),
    Product(
      id: 5,
      name: 'Queso Fresco',
      description: '400g',
      price: 8000,
      image: '',
      category: 'Lácteos',
      stock: 12,
    ),
    Product(
      id: 6,
      name: 'Yogur Natural',
      description: 'Pack de 4',
      price: 6000,
      image: '',
      category: 'Lácteos',
      stock: 18,
    ),
    Product(
      id: 7,
      name: 'Miel Pura',
      description: '500ml',
      price: 10000,
      image: '',
      category: 'Condimentos',
      stock: 6,
    ),
    Product(
      id: 8,
      name: 'Aceite de Oliva',
      description: '750ml',
      price: 15000,
      image: '',
      category: 'Condimentos',
      stock: 5,
    ),
  ];

  late List<String> categories;
  late List<Product> filteredProducts;

  @override
  void initState() {
    super.initState();
    categories = ['Todos', ...products.map((p) => p.category).toSet()];
    filteredProducts = products;
  }

  void filterProducts(String category) {
    setState(() {
      selectedCategory = category;
      if (category == 'Todos') {
        filteredProducts = products;
      } else {
        filteredProducts = products.where((p) => p.category == category).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(
        title: const Text('Merko'),
        backgroundColor: const Color(0xFF2196F3),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          Consumer<CartProvider>(
            builder: (context, cart, child) {
              return Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_cart),
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const CartScreen(),
                        ),
                      );
                    },
                  ),
                  if (cart.itemCount > 0)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        child: Text(
                          '${cart.itemCount}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Categorías
          Container(
            color: const Color(0xFF2196F3),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                child: Row(
                  children: categories.map((category) {
                    final isSelected = selectedCategory == category;
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: FilterChip(
                        label: Text(category),
                        selected: isSelected,
                        onSelected: (_) => filterProducts(category),
                        backgroundColor: Colors.white24,
                        selectedColor: Colors.white,
                        labelStyle: TextStyle(
                          color: isSelected ? const Color(0xFF2196F3) : Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
          // Grid de productos
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: filteredProducts.isEmpty
                  ? Center(
                      child: Text(
                        'No hay productos en esta categoría',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    )
                  : GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.75,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                      ),
                      itemCount: filteredProducts.length,
                      itemBuilder: (context, index) {
                        return ProductCard(
                          product: filteredProducts[index],
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
    );
}
