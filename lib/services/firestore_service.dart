import 'package:cloud_firestore/cloud_firestore.dart';
import '../data/product.dart';

Stream<List<Product>> streamProducts() {
  return FirebaseFirestore.instance
      .collection('products')
      .snapshots()
      .map((snap) => snap.docs.map(Product.fromFirestore).toList());
}

Future<List<Product>> fetchProductsOnce() async {
  final snap = await FirebaseFirestore.instance.collection('products').get();
  return snap.docs.map(Product.fromFirestore).toList();
}