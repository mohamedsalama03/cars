import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:car_showcase/core/models/car_item.dart';

class CarRemoteDataSource {
  const CarRemoteDataSource({
    required FirebaseFirestore firestore,
    this.collectionPath = 'cars',
  }) : _firestore = firestore;

  final FirebaseFirestore _firestore;
  final String collectionPath;

  Future<List<CarItem>> fetchCars() async {
    final snapshot = await _firestore.collection(collectionPath).get();
    return snapshot.docs
        .map((doc) => CarItem.fromMap(doc.data()))
        .toList(growable: false);
  }

  Future<void> seedCarsIfEmpty(List<CarItem> cars) async {
    final collection = _firestore.collection(collectionPath);
    final snapshot = await collection.limit(1).get();
    if (snapshot.docs.isNotEmpty || cars.isEmpty) {
      return;
    }

    final batch = _firestore.batch();
    for (final car in cars) {
      final docId = _toDocId('${car.brand}_${car.name}');
      batch.set(collection.doc(docId), car.toMap());
    }
    await batch.commit();
  }

  String _toDocId(String raw) {
    final sanitized = raw.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_');
    return sanitized.replaceAll(RegExp(r'^_+|_+$'), '');
  }
}
