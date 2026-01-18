class ProductDetailModel {
  final int id;
  final String nameAr;
  final String nameEn;
  final String descriptionAr;
  final String descriptionEn;
  final String image;
  final double price;
  final double priceTax;

  ProductDetailModel({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.descriptionAr,
    required this.descriptionEn,
    required this.image,
    required this.price,
    required this.priceTax,
  });

  factory ProductDetailModel.fromJson(Map<String, dynamic> json) {
    return ProductDetailModel(
      id: json['id'],
      nameAr: json['name_ar'] ?? "",
      nameEn: json['name_en'] ?? "",
      descriptionAr: json['description_ar'] ?? "لا يوجد وصف متوفر",
      descriptionEn: json['description_en'] ?? "No description available",
      image: json['image'] ?? "",
      price: double.tryParse(json['price'].toString()) ?? 0.0,
      priceTax: double.tryParse(json['price_tax'].toString()) ?? 0.0,
    );
  }
}
