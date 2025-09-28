import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// ------------------- MODELS -------------------
enum ProductCategory { seed, fertilizer, tool, pesticide, homeMade }

extension ProductCategoryExtension on ProductCategory {
  String get displayName {
    switch (this) {
      case ProductCategory.seed:
        return 'Seeds';
      case ProductCategory.fertilizer:
        return 'Fertilizers';
      case ProductCategory.tool:
        return 'Tools';
      case ProductCategory.pesticide:
        return 'Pesticides';
      case ProductCategory.homeMade:
        return 'Homemade';
    }
  }

  IconData get icon {
    switch (this) {
      case ProductCategory.seed:
        return Icons.eco;
      case ProductCategory.fertilizer:
        return Icons.science;
      case ProductCategory.tool:
        return Icons.build;
      case ProductCategory.pesticide:
        return Icons.bug_report;
      case ProductCategory.homeMade:
        return Icons.storefront;
    }
  }
}

class Product {
  final String id;
  final String name;
  final double price;
  final String imageUrl;
  final String description;
  final ProductCategory category;
  final String unit;
  final double rating;
  final String brand;
  final String region;
  final String shop;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.description,
    required this.category,
    required this.unit,
    this.rating = 0.0,
    this.brand = "Generic",
    this.region = "All India",
    this.shop = "AgroMart",
  });
}

// ------------------- PROVIDER -------------------
class FarmSupplyCart extends ChangeNotifier {
  final List<Product> _availableProducts = [
    Product(
      id: "seed_wheat_001",
      name: "High-Yield Wheat Seeds",
      price: 250,
      imageUrl: "assets/images/seefs_wheat.jpeg",
      description: "Premium wheat seeds with high yield and disease resistance.",
      category: ProductCategory.seed,
      unit: "per kg",
      rating: 4.5,
      brand: "AgroMax",
      region: "Punjab",
    ),
    Product(
      id: "seed_tomato_001",
      name: "Hybrid Tomato Seeds",
      price: 150,
      imageUrl: "assets/images/tomato_seeds.png",
      description: "Early maturing hybrid tomato seeds with high germination rate.",
      category: ProductCategory.seed,
      unit: "per packet",
      rating: 4.8,
      brand: "HarvestKing",
      region: "Maharashtra",
    ),
    Product(
      id: "seed_rice_001",
      name: "Basmati Rice Seeds",
      price: 300,
      imageUrl: "assets/images/basmati_seeds.jpeg",
      description: "Premium basmati rice seeds with superior aroma and yield.",
      category: ProductCategory.seed,
      unit: "per kg",
      rating: 4.6,
      brand: "GrainGold",
      region: "Haryana",
    ),
    Product(
      id: "fert_urea_001",
      name: "Urea Fertilizer",
      price: 300,
      imageUrl: "assets/images/urea_fertilizer.jpg",
      description: "Nitrogen-rich urea fertilizer for crop growth.",
      category: ProductCategory.fertilizer,
      unit: "per 50kg bag",
      rating: 4.2,
      brand: "FarmBoost",
      region: "All India",
    ),
    Product(
      id: "fert_compost_001",
      name: "Organic Compost",
      price: 500,
      imageUrl: "assets/images/organic_compost.webp",
      description: "100% organic compost for healthier soil and crops.",
      category: ProductCategory.fertilizer,
      unit: "per 25kg bag",
      rating: 4.7,
      brand: "Nature’s Gold",
      region: "All India",
    ),
    Product(
      id: "fert_dap_001",
      name: "DAP Fertilizer",
      price: 1200,
      imageUrl: "assets/images/dap.jpg",
      description: "High quality DAP fertilizer for better root growth.",
      category: ProductCategory.fertilizer,
      unit: "per 50kg bag",
      rating: 4.4,
      brand: "AgriPower",
      region: "All India",
    ),
  ];

  final List<Product> _userCart = [];
  int _rewardPoints = 0;

  List<Product> get products => _availableProducts;
  List<Product> get cart => _userCart;
  int get rewardPoints => _rewardPoints;

  void addToCart(Product product) {
    _userCart.add(product);
    notifyListeners();
  }

  void removeFromCart(Product product) {
    _userCart.remove(product);
    notifyListeners();
  }

  void clearCart() {
    _userCart.clear();
    notifyListeners();
  }

  double get totalPrice =>
      _userCart.fold(0, (sum, item) => sum + item.price);

  void redeemPoints(int points) {
    if (_rewardPoints >= points) {
      _rewardPoints -= points;
      notifyListeners();
    }
  }

  void addHomeMadeProduct(Product product) {
    _availableProducts.add(product);
    _rewardPoints += 50;
    notifyListeners();
  }
}

// ------------------- MAIN UI -------------------
class SeedsPage extends StatefulWidget {
  const SeedsPage({super.key});

  @override
  State<SeedsPage> createState() => _SeedsPageState();
}

class _SeedsPageState extends State<SeedsPage> {
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => FarmSupplyCart(),
      child: Scaffold(
        backgroundColor: Colors.grey.shade100,
        appBar: AppBar(
          title: const Text("🌱 Seeds & Fertilizers"),
          centerTitle: true,
          backgroundColor: Colors.green.shade800,
        ),
        body: Consumer<FarmSupplyCart>(
          builder: (context, cartProvider, _) {
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 10),

                  // Rewards Section
                  Card(
                    margin: const EdgeInsets.all(10),
                    elevation: 4,
                    color: Colors.yellow.shade50,
                    child: ListTile(
                      leading: const Icon(Icons.card_giftcard,
                          color: Colors.orange, size: 32),
                      title: Text("Reward Points: ${cartProvider.rewardPoints}",
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                      trailing: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange),
                        onPressed: () => cartProvider.redeemPoints(50),
                        child: const Text("Redeem 50"),
                      ),
                    ),
                  ),

                  // Cart Section
                  Card(
                    margin: const EdgeInsets.all(10),
                    elevation: 4,
                    child: ExpansionTile(
                      leading:
                      const Icon(Icons.shopping_cart, color: Colors.green),
                      title: Text(
                          "Cart (${cartProvider.cart.length}) - ₹${cartProvider.totalPrice.toStringAsFixed(0)}",
                          style: const TextStyle(fontWeight: FontWeight.w600)),
                      children: cartProvider.cart.isEmpty
                          ? [const ListTile(title: Text("Cart is empty"))]
                          : cartProvider.cart
                          .map((item) => ListTile(
                        title: Text(item.name,
                            style: const TextStyle(
                                fontWeight: FontWeight.w500)),
                        subtitle: Text("₹${item.price}"),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete,
                              color: Colors.red),
                          onPressed: () =>
                              cartProvider.removeFromCart(item),
                        ),
                      ))
                          .toList(),
                    ),
                  ),

                  // Add Homemade Fertilizer
                  Card(
                    margin: const EdgeInsets.all(10),
                    elevation: 4,
                    color: Colors.green.shade50,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("👩‍🌾 Sell Your Homemade Fertilizer",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16)),
                          const SizedBox(height: 6),
                          TextField(
                            controller: _nameController,
                            decoration: const InputDecoration(
                                labelText: "Product Name"),
                          ),
                          TextField(
                            controller: _priceController,
                            decoration:
                            const InputDecoration(labelText: "Price (₹)"),
                            keyboardType: TextInputType.number,
                          ),
                          const SizedBox(height: 10),
                          ElevatedButton.icon(
                            icon: const Icon(Icons.upload),
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green.shade700),
                            onPressed: () {
                              final name = _nameController.text;
                              final price =
                                  double.tryParse(_priceController.text) ?? 0;
                              if (name.isNotEmpty && price > 0) {
                                cartProvider.addHomeMadeProduct(Product(
                                  id: DateTime.now().toString(),
                                  name: name,
                                  price: price,
                                  imageUrl:
                                  "assets/images/organic_compost.webp",
                                  description:
                                  "Homemade organic fertilizer by a local farmer.",
                                  category: ProductCategory.homeMade,
                                  unit: "per kg",
                                  region: "Local Area",
                                  shop: "Local Farmer",
                                ));
                                _nameController.clear();
                                _priceController.clear();
                                ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                        content: Text(
                                            "$name listed! +50 reward points")));
                              }
                            },
                            label: const Text("Submit & Earn Rewards"),
                          )
                        ],
                      ),
                    ),
                  ),

                  // Products Grid
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: 0.75,
                      ),
                      itemCount: cartProvider.products.length,
                      itemBuilder: (_, index) {
                        final product = cartProvider.products[index];
                        return Card(
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(12)),
                                  child: Image.asset(product.imageUrl,
                                      fit: BoxFit.cover),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(product.name,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14)),
                                    const SizedBox(height: 4),
                                    Text("₹${product.price.toStringAsFixed(0)}",
                                        style: const TextStyle(
                                            color: Colors.green,
                                            fontWeight: FontWeight.w600)),
                                    Text(product.unit,
                                        style: const TextStyle(
                                            fontSize: 12,
                                            color: Colors.black54)),
                                  ],
                                ),
                              ),
                              Align(
                                alignment: Alignment.bottomRight,
                                child: IconButton(
                                  icon: const Icon(Icons.add_shopping_cart,
                                      color: Colors.green),
                                  onPressed: () =>
                                      cartProvider.addToCart(product),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
