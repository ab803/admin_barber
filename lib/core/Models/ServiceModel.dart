class ServiceModel {
  final String id;
  final String name;
  final String description;
  final double price;


  ServiceModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
  });

  // ✅ Convert Firestore document to ServiceModel
  factory ServiceModel.fromMap(Map<String, dynamic> data, String documentId) {
    return ServiceModel(
      id: documentId,
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
    );
  }

  // ✅ Convert to map for saving in Firestore
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'price': price,
    };
  }
}
