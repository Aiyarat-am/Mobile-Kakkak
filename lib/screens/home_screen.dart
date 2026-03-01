import 'dart:async';

import 'package:flutter/material.dart';
import 'pet_detail_screen.dart';
import '../widgets/custom_bottom_nav_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  final TextEditingController _searchController = TextEditingController();
  final Map<String, bool> favorites = {};
  final PageController _heroController = PageController(viewportFraction: 1);
  Timer? _heroTimer;
  int _heroIndex = 0;

  final List<String> _heroImages = const [
    'lib/images/siamese.jpg',
    'lib/images/bengal.jpg',
    'lib/images/abyssinian.jpg',
    'lib/images/british_shorthair.jpg',
    'lib/images/maine_coon.jpg',
    'lib/images/persian.jpg',
  ];

  String? _filterGender;
  String? _filterBreed;
  int? _maxAge;
  late RangeValues _priceRange;

  final List<_CatItem> _cats = const [
    _CatItem(
      name: 'Cat Nocca',
      breed: 'British Shorthair',
      gender: 'Female',
      ageYears: 13,
      priceThb: 35000,
      vaccinated: true,
      imageUrl: 'lib/images/british_shorthair.jpg',
    ),
    _CatItem(
      name: 'Milo',
      breed: 'Maine Coon',
      gender: 'Male',
      ageYears: 13,
      priceThb: 79999,
      vaccinated: true,
      imageUrl: 'lib/images/maine_coon.jpg',
    ),
    _CatItem(
      name: 'Luna',
      breed: 'Ragdoll',
      gender: 'Female',
      ageYears: 15,
      priceThb: 27000,
      vaccinated: true,
      imageUrl: 'lib/images/ragdoll.jpg',
    ),
    _CatItem(
      name: 'Simba',
      breed: 'Bengal',
      gender: 'Male',
      ageYears: 13,
      priceThb: 21500,
      vaccinated: true,
      imageUrl: 'lib/images/bengal.jpg',
    ),
    _CatItem(
      name: 'Coco',
      breed: 'Persian',
      gender: 'Female',
      ageYears: 12,
      priceThb: 12500,
      vaccinated: true,
      imageUrl: 'lib/images/persian.jpg',
    ),
    _CatItem(
      name: 'Leo',
      breed: 'Siamese',
      gender: 'Male',
      ageYears: 11,
      priceThb: 9999,
      vaccinated: true,
      imageUrl: 'lib/images/siamese.jpg',
    ),
  ];

  List<String> get _allBreeds {
    final breeds = _cats.map((cat) => cat.breed).toSet().toList()..sort();
    return ['All', ...breeds];
  }

  List<_CatItem> get _filteredCats {
    final query = _searchController.text.trim().toLowerCase();

    return _cats.where((cat) {
      final matchSearch = query.isEmpty ||
          cat.name.toLowerCase().contains(query) ||
          cat.breed.toLowerCase().contains(query);

      final matchGender = _filterGender == null || cat.gender == _filterGender;
      final matchBreed = _filterBreed == null || _filterBreed == 'All' || cat.breed == _filterBreed;
      final matchAge = _maxAge == null || cat.ageYears <= _maxAge!;
      final matchPrice = cat.priceThb >= _priceRange.start && cat.priceThb <= _priceRange.end;

      return matchSearch && matchGender && matchBreed && matchAge && matchPrice;
    }).toList();
  }

  List<_CatItem> get _latestCats => _filteredCats.take(6).toList();

  List<_CatItem> get _favoriteCats =>
      _cats.where((cat) => favorites[cat.name] ?? false).toList();

  double get _minPrice {
    if (_cats.isEmpty) return 0;
    return _cats
        .map((cat) => cat.priceThb)
        .reduce((value, element) => value < element ? value : element);
  }

  double get _maxPrice {
    if (_cats.isEmpty) return 1;
    return _cats
        .map((cat) => cat.priceThb)
        .reduce((value, element) => value > element ? value : element);
  }

  double get _sliderMaxPrice {
    if (_maxPrice <= _minPrice) return _minPrice + 1;
    return _maxPrice;
  }

  int get _priceDivisions {
    final span = (_sliderMaxPrice - _minPrice).round();
    if (span <= 0) return 1;
    return span > 100 ? 100 : span;
  }

  @override
  void initState() {
    super.initState();
    _priceRange = RangeValues(_minPrice, _maxPrice);
    _heroTimer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!mounted || !_heroController.hasClients || _heroImages.isEmpty) {
        return;
      }
      _heroIndex = (_heroIndex + 1) % _heroImages.length;
      _heroController.animateToPage(
        _heroIndex,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOut,
      );
    });
  }

  void onItemTapped(int index) {
    if (index == 0 && selectedIndex != 0) {
      setState(() {
        selectedIndex = 0;
      });
    }
  }

  @override
  void dispose() {
    _heroTimer?.cancel();
    _heroController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _openFilters() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFFF7F7F7),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) {
        String? tempGender = _filterGender;
        String? tempBreed = _filterBreed;
        int? tempMaxAge = _maxAge;
        RangeValues tempPriceRange = _priceRange;

        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Filter Cats',
                    style: TextStyle(color: Color(0xFF1F2933), fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  _filterDropdown(
                    label: 'Gender',
                    value: tempGender,
                    items: const ['Female', 'Male'],
                    onChanged: (value) => setModalState(() => tempGender = value),
                  ),
                  const SizedBox(height: 12),
                  _filterDropdown(
                    label: 'Breed',
                    value: tempBreed,
                    items: _allBreeds.where((item) => item != 'All').toList(),
                    onChanged: (value) => setModalState(() => tempBreed = value),
                  ),
                  const SizedBox(height: 12),
                  _filterDropdown(
                    label: 'Max Age',
                    value: tempMaxAge?.toString(),
                    items: List.generate(15, (index) => '${index + 1}'),
                    onChanged: (value) => setModalState(() => tempMaxAge = value == null ? null : int.parse(value)),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Price (THB ${tempPriceRange.start.round()} - ${tempPriceRange.end.round()})',
                    style: const TextStyle(color: Color(0xFF4B5563), fontWeight: FontWeight.w600),
                  ),
                  RangeSlider(
                    values: tempPriceRange,
                    min: _minPrice,
                    max: _sliderMaxPrice,
                    divisions: _priceDivisions,
                    activeColor: const Color(0xFF2C5364),
                    inactiveColor: const Color(0xFFB0BEC5),
                    labels: RangeLabels(
                      'THB ${tempPriceRange.start.round()}',
                      'THB ${tempPriceRange.end.round()}',
                    ),
                    onChanged: (value) => setModalState(() => tempPriceRange = value),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            setState(() {
                              _filterGender = null;
                              _filterBreed = null;
                              _maxAge = null;
                              _priceRange = RangeValues(_minPrice, _maxPrice);
                            });
                            Navigator.pop(context);
                          },
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFFCFD8DC)),
                            foregroundColor: const Color(0xFF1F2933),
                          ),
                          child: const Text('Reset'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() {
                              _filterGender = tempGender;
                              _filterBreed = tempBreed;
                              _maxAge = tempMaxAge;
                              _priceRange = tempPriceRange;
                            });
                            Navigator.pop(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2C5364),
                            foregroundColor: Colors.white,
                          ),
                          child: const Text('Apply'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _filterDropdown({
    required String label,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      dropdownColor: Colors.white,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Color(0xFF4B5563)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFCFD8DC)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF2C5364)),
        ),
      ),
      style: const TextStyle(color: Color(0xFF1F2933)),
      iconEnabledColor: const Color(0xFF4B5563),
      items: [
        const DropdownMenuItem<String>(value: null, child: Text('Any')),
        ...items.map((item) => DropdownMenuItem<String>(value: item, child: Text(item))),
      ],
      onChanged: onChanged,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: Container(
        color: const Color(0xFFF7F7F7),
        child: SafeArea(
          child: Column(
            children: [
              // App bar area
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.white,
                      child: const Icon(Icons.location_on_outlined, color: Colors.grey),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('Cat Market', style: TextStyle(color: Color(0xFF2C5364), fontWeight: FontWeight.bold)),
                          SizedBox(height: 2),
                          Text('Cat marketplace', style: TextStyle(color: Colors.black54, fontSize: 12)),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.black12),
                        ),
                        child: const Icon(Icons.notifications_outlined, color: Color(0xFF2C5364)),
                      ),
                    )
                  ],
                ),
              ),

              // Search bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.search, color: Colors.grey),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                controller: _searchController,
                                onChanged: (_) => setState(() {}),
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  hintText: 'Search cats or breeds',
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                _searchController.clear();
                                setState(() {});
                              },
                              icon: const Icon(Icons.clear, color: Colors.grey),
                            )
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Material(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: _openFilters,
                        child: const Padding(
                          padding: EdgeInsets.all(12),
                          child: Icon(Icons.tune, color: Color(0xFF2C5364)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // Banner
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Container(
                  width: double.infinity,
                  height: 250,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withValues(alpha: 0.14), blurRadius: 12, offset: const Offset(0, 4)),
                    ],
                  ),
                  child: Stack(
                    children: [
                      PageView.builder(
                        controller: _heroController,
                        onPageChanged: (index) => setState(() => _heroIndex = index),
                        itemCount: _heroImages.length,
                        itemBuilder: (context, index) {
                          return Image.asset(
                            _heroImages[index],
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Image.asset(
                              'lib/images/page-1.png',
                              fit: BoxFit.cover,
                            ),
                          );
                        },
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Color(0x99000000), Color(0x22000000)],
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                            ),
                          ),
                        ),
                      ),
                      const Positioned(
                        left: 16,
                        bottom: 18,
                        child: Text(
                          'Find Your Perfect Cat Companion',
                          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Positioned(
                        bottom: 12,
                        right: 12,
                        child: Row(
                          children: List.generate(_heroImages.length, (index) {
                            final isActive = index == _heroIndex;
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 220),
                              margin: const EdgeInsets.symmetric(horizontal: 3),
                              width: isActive ? 16 : 7,
                              height: 7,
                              decoration: BoxDecoration(
                                color: isActive ? Colors.white : Colors.white54,
                                borderRadius: BorderRadius.circular(20),
                              ),
                            );
                          }),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // Favorites shortcut
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox.shrink(),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => _MyFavoritesScreen(favoriteCats: _favoriteCats),
                          ),
                        );
                      },
                      child: const Text('My Favorites', style: TextStyle(color: Color(0xFF2C5364))),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: const [
                    Text('Latest Cats', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87)),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // Product grid
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 0.62,
                    ),
                    itemCount: _latestCats.length,
                    itemBuilder: (context, index) {
                      return _buildPetCard(_latestCats[index]);
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(currentIndex: selectedIndex, onTap: onItemTapped),
    );
  }

  ImageProvider _imageProvider(String imageUrl) {
    if (imageUrl.startsWith('http')) {
      return NetworkImage(imageUrl);
    }
    return AssetImage(imageUrl);
  }

  // Pet card builder
  Widget _buildPetCard(_CatItem cat) {
    final bool isFav = favorites[cat.name] ?? false;
    final bool isPremium = cat.priceThb >= 550;
    final Color badgeColor = isPremium ? const Color(0xFFC9A227) : const Color(0xFF1E9E68);

    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => PetDetailScreen(
            name: cat.name,
            price: 'THB ${cat.priceThb.toStringAsFixed(0)}',
            imageUrl: cat.imageUrl,
            gender: cat.gender,
            age: '${cat.ageYears} years',
          ),
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Hero(
                  tag: cat.name,
                  child: Container(
                    height: 140,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(topLeft: Radius.circular(18), topRight: Radius.circular(18)),
                      image: DecorationImage(image: _imageProvider(cat.imageUrl), fit: BoxFit.cover),
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E9E68),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text('NEW', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: () => setState(() => favorites[cat.name] = !isFav),
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.9), shape: BoxShape.circle),
                      child: Icon(isFav ? Icons.favorite : Icons.favorite_border, color: isFav ? Colors.red : Colors.grey, size: 18),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(cat.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text('${cat.gender} • ${cat.ageYears} years', style: const TextStyle(color: Colors.black54, fontSize: 12)),
                  const SizedBox(height: 2),
                  Text(cat.breed, style: const TextStyle(color: Colors.black87, fontSize: 12, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: Colors.green.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(8)),
                        child: const Text('Vaccinated ✅', style: TextStyle(color: Colors.green, fontSize: 11, fontWeight: FontWeight.w600)),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: badgeColor,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          'THB ${cat.priceThb.toStringAsFixed(0)}',
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CatItem {
  final String name;
  final String breed;
  final String gender;
  final int ageYears;
  final double priceThb;
  final bool vaccinated;
  final String imageUrl;

  const _CatItem({
    required this.name,
    required this.breed,
    required this.gender,
    required this.ageYears,
    required this.priceThb,
    required this.vaccinated,
    required this.imageUrl,
  });
}

class _MyFavoritesScreen extends StatelessWidget {
  final List<_CatItem> favoriteCats;

  const _MyFavoritesScreen({required this.favoriteCats});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Favorites'),
        foregroundColor: const Color(0xFF1F2933),
      ),
      backgroundColor: const Color(0xFFF7F7F7),
      body: favoriteCats.isEmpty
          ? const Center(
              child: Text(
                'No favorite cats yet',
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: favoriteCats.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final cat = favoriteCats[index];
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: cat.imageUrl.startsWith('http')
                          ? Image.network(cat.imageUrl, width: 56, height: 56, fit: BoxFit.cover)
                          : Image.asset(cat.imageUrl, width: 56, height: 56, fit: BoxFit.cover),
                    ),
                    title: Text(cat.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('${cat.breed} • ${cat.gender} • ${cat.ageYears} years'),
                    trailing: Text('THB ${cat.priceThb.toStringAsFixed(0)}', style: const TextStyle(fontWeight: FontWeight.w700)),
                  ),
                );
              },
            ),
    );
  }
}
