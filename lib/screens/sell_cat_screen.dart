import 'package:flutter/material.dart';
import '../data/sell_listing_store.dart';

class SellCatScreen extends StatefulWidget {
  final String? initialName;
  final String? initialBreed;
  final String? initialGender;
  final int? initialAgeYears;
  final double? initialPriceThb;
  final bool? initialVaccinated;
  final String? initialImagePath;

  const SellCatScreen({
    super.key,
    this.initialName,
    this.initialBreed,
    this.initialGender,
    this.initialAgeYears,
    this.initialPriceThb,
    this.initialVaccinated,
    this.initialImagePath,
  });

  @override
  State<SellCatScreen> createState() => _SellCatScreenState();
}

class _SellCatScreenState extends State<SellCatScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _breedController;
  late final TextEditingController _ageController;
  late final TextEditingController _priceController;
  late final TextEditingController _imageController;
  late final TextEditingController _descriptionController;

  String? _gender;
  bool _vaccinated = true;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName ?? '');
    _breedController = TextEditingController(text: widget.initialBreed ?? '');
    _ageController = TextEditingController(
      text: widget.initialAgeYears == null ? '' : widget.initialAgeYears.toString(),
    );
    _priceController = TextEditingController(
      text: widget.initialPriceThb == null ? '' : widget.initialPriceThb!.toStringAsFixed(0),
    );
    _imageController = TextEditingController(text: widget.initialImagePath ?? '');
    _descriptionController = TextEditingController();
    _gender = widget.initialGender;
    _vaccinated = widget.initialVaccinated ?? true;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _breedController.dispose();
    _ageController.dispose();
    _priceController.dispose();
    _imageController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final listing = SellListing(
      name: _nameController.text.trim(),
      breed: _breedController.text.trim(),
      gender: _gender!,
      ageYears: int.parse(_ageController.text.trim()),
      priceThb: double.parse(_priceController.text.trim()),
      vaccinated: _vaccinated,
      imagePath: _imageController.text.trim(),
      description: _descriptionController.text.trim(),
    );

    SellListingStore.add(listing);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Your cat listing has been posted.')),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sell Your Cat'),
        foregroundColor: const Color(0xFF1F2933),
      ),
      backgroundColor: const Color(0xFFF7F7F7),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _label('Image (Asset Path or URL)'),
                _input(
                  controller: _imageController,
                  hint: 'e.g. lib/images/siamese.jpg',
                  validator: (value) => (value == null || value.trim().isEmpty)
                      ? 'Please enter an image path'
                      : null,
                ),
                const SizedBox(height: 12),
                _label('Listing Title'),
                _input(
                  controller: _nameController,
                  hint: 'e.g. Scottish Fold Female',
                  validator: (value) => (value == null || value.trim().isEmpty)
                      ? 'Please enter a listing title'
                      : null,
                ),
                const SizedBox(height: 12),
                _label('Breed / Category'),
                _input(
                  controller: _breedController,
                  hint: 'e.g. British Shorthair',
                  validator: (value) => (value == null || value.trim().isEmpty)
                      ? 'Please enter a breed'
                      : null,
                ),
                const SizedBox(height: 12),
                _label('Gender'),
                DropdownButtonFormField<String>(
                  initialValue: _gender,
                  decoration: _decor('Select gender'),
                  items: const [
                    DropdownMenuItem(value: 'Male', child: Text('Male')),
                    DropdownMenuItem(value: 'Female', child: Text('Female')),
                  ],
                  onChanged: (value) => setState(() => _gender = value),
                  validator: (value) => value == null ? 'Please select a gender' : null,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _label('Age (Years)'),
                          _input(
                            controller: _ageController,
                            hint: 'e.g. 2',
                            keyboardType: TextInputType.number,
                            validator: (value) {
                              final parsed = int.tryParse(value ?? '');
                              if (parsed == null) return 'Enter a valid number';
                              if (parsed <= 0) return 'Age must be greater than 0';
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _label('Price (THB)'),
                          _input(
                            controller: _priceController,
                            hint: 'e.g. 25000',
                            keyboardType: TextInputType.number,
                            validator: (value) {
                              final parsed = double.tryParse(value ?? '');
                              if (parsed == null) return 'Enter a valid number';
                              if (parsed <= 0) return 'Price must be greater than 0';
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Vaccinated'),
                  value: _vaccinated,
                  onChanged: (value) => setState(() => _vaccinated = value),
                ),
                const SizedBox(height: 8),
                _label('Additional Details'),
                TextFormField(
                  controller: _descriptionController,
                  maxLines: 4,
                  decoration: _decor('Health, behavior, delivery options, etc.'),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _submit,
                    icon: const Icon(Icons.check_circle_outline),
                    label: const Text('Publish Listing'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2C5364),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFF1F2933),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _input({
    required TextEditingController controller,
    required String hint,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      decoration: _decor(hint),
    );
  }

  InputDecoration _decor(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF2C5364), width: 1.6),
      ),
    );
  }
}
