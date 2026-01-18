import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:trust_task/core/routing/app_router.dart';
import 'package:trust_task/core/user_data/locale_cubit.dart';
import 'package:trust_task/core/user_data/user_cubit.dart';
import 'package:trust_task/core/user_data/user_state.dart';
import 'package:trust_task/features/cart/data/models/cart_req.dart';
import 'package:trust_task/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:trust_task/features/products/data/models/product_addons_model.dart';
import 'package:trust_task/features/products/presentation/cubit/product_details_cubit.dart';
import 'package:trust_task/features/products/presentation/cubit/product_details_state.dart';

class ProductDetailsScreen extends StatefulWidget {
  final int productId;
  const ProductDetailsScreen({super.key, required this.productId});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  Map<String, AddonOption> selectedOptions = {};
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    final locale = context.watch<LocaleCubit>().state;
    bool isAr = locale.languageCode == 'ar';

    return Scaffold(
      backgroundColor: const Color(0xFFF9F3EE),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF9F3EE),
        title: Text(isAr ? "تفاصيل المنتج" : "Product Details"),
        centerTitle: true,
      ),
      body: BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
        builder: (context, state) {
          if (state is ProductDetailsLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ProductDetailsLoaded) {
            final addonsModel = state.addons;
            final product = state.product;

            return Column(
              children: [
                Expanded(
                  child: ListView(
                    children: [
                      _buildProductHeader(product, isAr),
                      const Divider(
                        height: 30,
                        thickness: 8,
                        color: Color(0xFFF5F5F5),
                      ),
                      if (addonsModel != null && addonsModel.blocks.isNotEmpty)
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: addonsModel.blocks.length,
                          itemBuilder: (context, index) {
                            final block = addonsModel.blocks[index];
                            return _buildAddonSection(block, isAr);
                          },
                        )
                      else
                        Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Center(
                            child: Text(
                              isAr
                                  ? "لا توجد إضافات متاحة"
                                  : "No addons available",
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                _buildBottomActionSection(product, isAr),
              ],
            );
          } else if (state is ProductDetailsError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox();
        },
      ),
    );
  }

  Widget _buildProductHeader(dynamic product, bool isAr) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Hero(
            tag: 'meal_${product.id}',
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                product.image ?? "",
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: double.infinity,
                  height: 250,
                  color: Colors.grey[200],
                  child: const Icon(
                    Icons.fastfood,
                    size: 80,
                    color: Colors.grey,
                  ),
                ),
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    width: double.infinity,
                    height: 250,
                    color: Colors.grey[100],
                    child: const Center(
                      child: CircularProgressIndicator(color: Colors.red),
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            (isAr ? product.nameAr : product.nameEn) ??
                (isAr ? "اسم المنتج" : "Product Name"),
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            (isAr ? product.descriptionAr : product.descriptionEn) ?? "",
            textAlign: isAr ? TextAlign.right : TextAlign.left,
            style: TextStyle(fontSize: 14, color: Colors.grey[600]),
          ),
          const SizedBox(height: 12),
          Text(
            "${product.price ?? 0} ${isAr ? 'ج.م' : 'EGP'}",
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddonSection(AddonBlock block, bool isAr) {
    return Column(
      crossAxisAlignment: isAr
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        ListTile(
          title: Text(
            isAr ? block.titleAr : block.title,
            textAlign: isAr ? TextAlign.right : TextAlign.left,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          tileColor: Colors.grey[100],
        ),
        ...block.options.map((option) {
          return RadioListTile<AddonOption>(
            title: Text(
              isAr ? option.labelAr : option.label,
              textAlign: isAr ? TextAlign.right : TextAlign.left,
            ),
            value: option,
            groupValue: selectedOptions[block.id.toString()],
            secondary: Text("${option.price} ${isAr ? 'ج.م' : 'EGP'}"),
            onChanged: (val) {
              setState(() {
                selectedOptions[block.id.toString()] = val!;
              });
            },
          );
        }).toList(),
      ],
    );
  }

  Widget _buildBottomActionSection(dynamic product, bool isAr) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey[300]!),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.remove, color: Colors.red),
                  onPressed: () {
                    if (quantity > 1) setState(() => quantity--);
                  },
                ),
                Text(
                  "$quantity",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add, color: Colors.green),
                  onPressed: () => setState(() => quantity++),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          BlocBuilder<UserCubit, UserState>(
            builder: (context, userState) {
              bool isUserReady = userState is UserLoaded;

              return Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isUserReady
                        ? const Color(0xFFE30613)
                        : Colors.grey,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: !isUserReady
                      ? null
                      : () {
                          final guestId = (userState as UserLoaded).guestId;

                          List<AddonState> finalAddons = selectedOptions.values
                              .map((option) {
                                return AddonState(
                                  id: 0,
                                  name: isAr ? option.labelAr : option.label,
                                  price: option.price?.toString() ?? "0",
                                );
                              })
                              .toList();

                          final request = AddToCartRequest(
                            guestId: guestId,
                            items: [
                              CartItemRequest(
                                productId: product.id,
                                quantity: quantity,
                                addons: finalAddons,
                              ),
                            ],
                          );

                          context.read<CartCubit>().addItemToCart(request);

                          context.go(AppRouter.kHome);
                        },
                  child: isUserReady
                      ? Text(
                          isAr ? "إضافة إلى السلة" : "Add to Cart",
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      : const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
