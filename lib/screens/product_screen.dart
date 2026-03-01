import 'package:flutter/material.dart';

import '../constant/my_constant.dart';
import '../data/product.dart';
import '../services/firestore_service.dart';
import '../widgets/app_background.dart';
import '../widgets/custom_bottom_nav_bar.dart';
import 'product_detail_screen.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  String _selectedOrigin = 'All';
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();
  late final ScrollController _categoryScrollController;
  final Map<String, _CartLine> _cart = {};

  @override
  void initState() {
    super.initState();
    _categoryScrollController = ScrollController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _categoryScrollController.dispose();
    super.dispose();
  }

  List<String> _buildOrigins(List<Product> products) {
    final origins = products.map((p) => p.origin).toSet().toList()..sort();
    return ['All', ...origins.take(8)];
  }

  List<Product> _filteredProducts(List<Product> products) {
    final originFiltered = _selectedOrigin == 'All'
        ? products
        : products.where((p) => p.origin == _selectedOrigin).toList();

    if (_searchQuery.trim().isEmpty) return originFiltered;
    final query = _searchQuery.toLowerCase();
    return originFiltered.where((p) {
      return p.title.toLowerCase().contains(query) ||
          p.temperament.toLowerCase().contains(query) ||
          p.origin.toLowerCase().contains(query);
    }).toList();
  }

  int get _cartCount => _cart.values.fold(0, (sum, line) => sum + line.quantity);

  double get _cartTotal =>
      _cart.values.fold(0, (sum, line) => sum + (line.product.price * line.quantity));

  void _addToCart(Product product) {
    setState(() {
      final existing = _cart[product.id];
      if (existing == null) {
        _cart[product.id] = _CartLine(product: product, quantity: 1);
      } else {
        existing.quantity += 1;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${product.title} added to cart')),
    );
  }

  void _openCartSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFFF7F7F7),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        String selectedPayment = 'PromptPay';

        return StatefulBuilder(
          builder: (context, setModalState) {
            final cartItems = _cart.values.toList();
            final total = _cartTotal;

            return Padding(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom + 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Shopping Cart',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  if (cartItems.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 24),
                      child: Center(child: Text('Your cart is empty')),
                    )
                  else ...[
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 260),
                      child: ListView.separated(
                        shrinkWrap: true,
                        itemCount: cartItems.length,
                        separatorBuilder: (_, _) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          final line = cartItems[index];
                          return ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(line.product.title),
                            subtitle: Text(
                              'THB ${line.product.price.toStringAsFixed(0)} x ${line.quantity}',
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  onPressed: () {
                                    setState(() {
                                      if (line.quantity > 1) {
                                        line.quantity -= 1;
                                      } else {
                                        _cart.remove(line.product.id);
                                      }
                                    });
                                    setModalState(() {});
                                  },
                                  icon: const Icon(Icons.remove_circle_outline),
                                ),
                                Text('${line.quantity}'),
                                IconButton(
                                  onPressed: () {
                                    setState(() => line.quantity += 1);
                                    setModalState(() {});
                                  },
                                  icon: const Icon(Icons.add_circle_outline),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text('Payment Method', style: TextStyle(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final method in [
                          'PromptPay',
                          'Credit/Debit Card',
                          'Bank Transfer',
                          'Cash on Delivery'
                        ])
                          ChoiceChip(
                            label: Text(method),
                            selected: selectedPayment == method,
                            onSelected: (_) => setModalState(() => selectedPayment = method),
                          ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Total: THB ${total.toStringAsFixed(0)}',
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            final message =
                                'Payment successful (${selectedPayment}) THB ${total.toStringAsFixed(0)}';
                            setState(() => _cart.clear());
                            Navigator.pop(context);
                            showDialog<void>(
                              context: this.context,
                              builder: (dialogContext) {
                                return AlertDialog(
                                  title: const Text('Payment Successful'),
                                  content: Text(message),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.of(dialogContext).pop(),
                                      child: const Text('OK'),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2C5364),
                            foregroundColor: Colors.white,
                          ),
                          child: const Text('Pay Now'),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildOriginButton(String origin) {
    final isSelected = _selectedOrigin == origin;
    return GestureDetector(
      onTap: () => setState(() => _selectedOrigin = origin),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF2C5364) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? const Color(0xFF2C5364) : const Color(0xFFCFD8DC),
          ),
        ),
        child: Text(
          origin,
          style: TextStyle(
            color: isSelected ? Colors.white : const Color(0xFF263238),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: AppBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                child: Row(
                  children: [
                    Text(
                      'Cat Market',
                      style: headerStyle.copyWith(color: const Color(0xFF1F2933), fontSize: 22),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: _openCartSheet,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: const Color(0xFFD1D5DB)),
                            ),
                            child: const Icon(Icons.shopping_bag_outlined, color: Color(0xFF1F2933)),
                          ),
                          if (_cartCount > 0)
                            Positioned(
                              right: -6,
                              top: -6,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  '$_cartCount',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.search, color: Colors.grey),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Search breeds, origin, temperament',
                          ),
                          onChanged: (value) => setState(() => _searchQuery = value),
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchQuery = '');
                        },
                        icon: const Icon(Icons.clear, color: Colors.grey),
                      )
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              StreamBuilder<List<Product>>(
                stream: streamProducts(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting && !snapshot.hasData) {
                    return const Expanded(
                      child: Center(child: CircularProgressIndicator(color: Color(0xFF2C5364))),
                    );
                  }

                  if (snapshot.hasError) {
                    return Expanded(
                      child: Center(
                        child: Text(
                          'Loading failed: ${snapshot.error}',
                          style: subBodyStyle.copyWith(color: const Color(0xFF4B5563)),
                        ),
                      ),
                    );
                  }

                  final products = snapshot.data ?? [];
                  final origins = _buildOrigins(products);
                  final filteredProducts = _filteredProducts(products);

                  return Expanded(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 18),
                          child: Row(
                            children: const [
                              Text(
                                'Category',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF1F2933),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Scrollbar(
                          controller: _categoryScrollController,
                          thickness: 8,
                          radius: const Radius.circular(4),
                          child: SingleChildScrollView(
                            controller: _categoryScrollController,
                            scrollDirection: Axis.horizontal,
                            physics: const BouncingScrollPhysics(),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 18, right: 18, bottom: 8),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  for (int index = 0; index < origins.length; index++)
                                    Padding(
                                      padding: EdgeInsets.only(right: index == origins.length - 1 ? 0 : 10),
                                      child: _buildOriginButton(origins[index]),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Expanded(
                          child: GridView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 18),
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 14,
                              crossAxisSpacing: 14,
                              childAspectRatio: 0.68,
                            ),
                            itemCount: filteredProducts.length,
                            itemBuilder: (context, index) => _buildProductCard(filteredProducts[index]),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(currentIndex: 2, onTap: (_) {}),
    );
  }

  Widget _buildProductCard(Product product) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => ProductDetailScreen(product: product)),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 10, offset: const Offset(0, 4)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
              child: Hero(
                tag: 'product-${product.id}',
                child: _productImage(product.image),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: const Color(0xFFEAF3F9), borderRadius: BorderRadius.circular(8)),
                        child: Text(product.origin, style: const TextStyle(fontSize: 11, color: Color(0xFF3A7CA5))),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: const Color(0xFFFFF3E0), borderRadius: BorderRadius.circular(8)),
                        child: Text('${product.lifeSpan} yrs', style: const TextStyle(fontSize: 11, color: Color(0xFFF39C12))),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text('THB ${product.price.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 6),
                  Text(product.temperament, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.black54, fontSize: 12)),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => _addToCart(product),
                      icon: const Icon(Icons.shopping_cart_checkout, size: 16),
                      label: const Text('Buy'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2C5364),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _productImage(String imageUrl) {
    final fallbackAsset = _fallbackAssetFor(imageUrl);

    if (imageUrl.startsWith('asset:')) {
      final assetPath = imageUrl.replaceFirst('asset:', '');
      return Image.asset(
        assetPath,
        height: 140,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          debugPrint('❌ Asset image error for $assetPath: $error');
          return Image.asset(
            fallbackAsset,
            height: 140,
            width: double.infinity,
            fit: BoxFit.cover,
          );
        },
      );
    }

    return Image.network(
      imageUrl,
      height: 140,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        debugPrint('❌ Network image error for $imageUrl: $error');
        return Image.asset(
          fallbackAsset,
          height: 140,
          width: double.infinity,
          fit: BoxFit.cover,
        );
      },
    );
  }

  String _fallbackAssetFor(String seed) {
    final index = seed.hashCode.abs() % 3;
    return 'lib/images/page-${index + 1}.png';
  }
}

class _CartLine {
  final Product product;
  int quantity;

  _CartLine({required this.product, required this.quantity});
}
