import 'package:flutter/foundation.dart';

class SellListing {
  final String name;
  final String breed;
  final String gender;
  final int ageYears;
  final double priceThb;
  final bool vaccinated;
  final String imagePath;
  final String description;

  const SellListing({
    required this.name,
    required this.breed,
    required this.gender,
    required this.ageYears,
    required this.priceThb,
    required this.vaccinated,
    required this.imagePath,
    required this.description,
  });
}

class SellListingStore {
  SellListingStore._();

  static final ValueNotifier<List<SellListing>> listings =
      ValueNotifier<List<SellListing>>(<SellListing>[]);

  static void add(SellListing listing) {
    listings.value = [...listings.value, listing];
  }
}
