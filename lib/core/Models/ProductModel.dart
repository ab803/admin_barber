class ProductModel {
  final String productID;
  final String productName;
  final double productPrice;
  final String ProductCategory;
  final String productDescription;
  final String imgUrl;
  final String ProductStatus;

  ProductModel({
    required this.productID,
    required this.productName,
    required this.productPrice,
    required this.productDescription,
    required this.ProductCategory,
    required this.imgUrl,
    required this.ProductStatus,
  });

  Map<String, dynamic> toMap() {
    return {
      'productID': productID,
      'productName': productName,
      'productPrice': productPrice,
      'ProductCategory': ProductCategory,
      'productDescription': productDescription,
      'imgUrl': imgUrl,
      'productStatus': ProductStatus,
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      productID: map['productID'] ?? '',
      productName: map['productName'] ?? '',
      ProductCategory: map['ProductCategory'] ?? '',
      productPrice: (map['productPrice'] is int)
          ? (map['productPrice'] as int).toDouble()
          : (map['productPrice'] ?? 0.0),
      productDescription: map['productDescription'] ?? '',
      imgUrl: map['imgUrl'] ?? '',
      ProductStatus: map['productStatus'] ?? '',
    );
  }
}
