class ProductAddonsModel {
  final List<AddonBlock> blocks;

  ProductAddonsModel({required this.blocks});

  factory ProductAddonsModel.fromJson(Map<String, dynamic> json) {
    return ProductAddonsModel(
      blocks: json['blocks'] != null
          ? (json['blocks'] as List).map((i) => AddonBlock.fromJson(i)).toList()
          : [],
    );
  }
}

class AddonBlock {
  final String id;
  final String title;
  final String titleAr;
  final List<AddonOption> options;
  final int min;
  final int max;
  final bool isMulti;

  AddonBlock({
    required this.id,
    required this.title,
    required this.titleAr,
    required this.options,
    required this.min,
    required this.max,
    required this.isMulti,
  });

  factory AddonBlock.fromJson(Map<String, dynamic> json) {
    final addonData = json['addons'][0];

    return AddonBlock(
      id: addonData['id'].toString(),
      title: addonData['title'] ?? "",
      titleAr: addonData['title_ar'] ?? "",
      min: addonData['min_max_rules']['min'] ?? 0,
      max: addonData['min_max_rules']['max'] ?? 0,
      isMulti: addonData['IsMultiChoise'] ?? false,
      options: (addonData['options'] as List)
          .map((i) => AddonOption.fromJson(i))
          .toList(),
    );
  }
}

class AddonOption {
  final String label;
  final String labelAr;
  final String price;
  final bool selectedByDefault;

  AddonOption({
    required this.label,
    required this.labelAr,
    required this.price,
    required this.selectedByDefault,
  });

  factory AddonOption.fromJson(Map<String, dynamic> json) {
    return AddonOption(
      label: json['label'] ?? "",
      labelAr: json['label_ar'] ?? "",
      price: (json['price'] == null || json['price'].toString().isEmpty)
          ? "0"
          : json['price'].toString(),
      selectedByDefault: json['selected_by_default'] ?? false,
    );
  }
}
