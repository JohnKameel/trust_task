class Product {
  final int id;
  final String name;
  final String slug;
  final String status;
  final bool featured;
  final String description;
  final String shortDescription;
  final String price;
  final String regularPrice;
  final String salePrice;
  final bool onSale;
  final String? nameEn;
  final String? nameAr;
  final String? descriptionEn;
  final String? descriptionAr;
  final String image;
  final List<int> relatedIds;
  final String type;
  final List<Product> variations;

  Product({
    required this.id,
    required this.name,
    required this.slug,
    required this.status,
    required this.featured,
    required this.description,
    required this.shortDescription,
    required this.price,
    required this.regularPrice,
    required this.salePrice,
    required this.onSale,
    this.nameEn,
    this.nameAr,
    this.descriptionEn,
    this.descriptionAr,
    required this.image,
    required this.relatedIds,
    required this.type,
    required this.variations,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json["id"] ?? 0,
    name: json["name"] ?? "",
    slug: json["slug"] ?? "",
    status: json["status"] ?? "publish",
    featured: json["featured"] ?? false,
    description: json["description"] ?? "",
    shortDescription: json["short_description"] ?? "",
    price: json["price"]?.toString() ?? "0",
    regularPrice: json["regular_price"]?.toString() ?? "0",
    salePrice: json["sale_price"]?.toString() ?? "",
    onSale: json["on_sale"] ?? false,
    nameEn: json["name_en"],
    nameAr: json["name_ar"],
    descriptionEn: json["description_en"],
    descriptionAr: json["description_ar"],
    image: json["image"] ?? "",
    relatedIds: json["related_ids"] == null
        ? []
        : List<int>.from(json["related_ids"].map((x) => x)),
    type: json["type"] ?? "simple",
    variations: json["variations"] == null
        ? []
        : List<Product>.from(
            json["variations"].map((x) => Product.fromJson(x)),
          ),
  );
  double get priceAsDouble => double.tryParse(price) ?? 0.0;
}
