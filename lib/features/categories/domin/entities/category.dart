import 'package:trust_task/features/categories/domin/entities/meal.dart';

class Category {
  final int id;
  final String nameEn;
  final String nameAr;
  final String image;
  final List<Product> products;

  Category({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.image,
    required this.products,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json["id"] ?? 0,
    nameEn: json["name_en"] ?? "",
    nameAr: json["name_ar"] ?? "",
    image: json["image"] ?? "",
    products: json["products"] == null
        ? []
        : List<Product>.from(json["products"].map((x) => Product.fromJson(x))),
  );
}
