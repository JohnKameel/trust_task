import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trust_task/core/user_data/locale_cubit.dart';
import 'package:trust_task/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:trust_task/features/cart/presentation/cubit/cart_state.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context.watch<LocaleCubit>().state;
    bool isAr = locale.languageCode == 'ar';

    return Scaffold(
      backgroundColor: const Color(0xFFF9F3EE),
      appBar: AppBar(
        title: Text(
          isAr ? "سلة المشتريات" : "Shopping Cart",
          style: const TextStyle(color: Colors.black),
        ),
        backgroundColor: const Color(0xFFF9F3EE),
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state is CartLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is CartLoaded) {
            final cart = state.cart;
            if (cart.items.isEmpty) {
              return Center(
                child: Text(isAr ? "السلة فارغة" : "Your cart is empty"),
              );
            }
            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: cart.items.length,
                    itemBuilder: (context, index) {
                      final item = cart.items[index];
                      return _buildCartItem(item, isAr);
                    },
                  ),
                ),
                _buildCartSummary(cart, isAr),
              ],
            );
          } else if (state is CartError) {
            return Center(child: Text(state.message));
          }
          return Center(
            child: Text(isAr ? "السلة فارغة" : "Your cart is empty"),
          );
        },
      ),
    );
  }

  Widget _buildCartItem(dynamic item, bool isAr) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              item.image,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: 80,
                height: 80,
                color: Colors.grey[200],
                child: const Icon(Icons.fastfood),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: isAr
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                Text(
                  (isAr
                      ? item.productNameAr
                      : (item.productNameEn ?? item.productNameAr)),
                  textAlign: isAr ? TextAlign.right : TextAlign.left,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                if (item.addons.isNotEmpty)
                  Text(
                    item.addons.map((e) => e.name).join(isAr ? " ، " : " , "),
                    textAlign: isAr ? TextAlign.right : TextAlign.left,
                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                  ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "${item.price} ${isAr ? 'ج.م' : 'EGP'}",
                      style: const TextStyle(
                        color: Color(0xFFE30613),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "${isAr ? 'الكمية' : 'Qty'}: ${item.quantity}",
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartSummary(dynamic cart, bool isAr) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20),
        ],
      ),
      child: Column(
        children: [
          _summaryRow(
            isAr ? "المجموع الفرعي" : "Subtotal",
            "${cart.totalPrice} ${isAr ? 'ج.م' : 'EGP'}",
            isAr,
          ),
          _summaryRow(
            isAr ? "الضريبة (VAT)" : "Tax (VAT)",
            "${cart.vat} ${isAr ? 'ج.م' : 'EGP'}",
            isAr,
          ),
          const Divider(),
          _summaryRow(
            isAr ? "الإجمالي النهائي" : "Total Amount",
            "${cart.totalPriceWithTax} ${isAr ? 'ج.م' : 'EGP'}",
            isAr,
            isTotal: true,
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE30613),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                isAr ? "إتمام الشراء" : "Checkout",
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(
    String title,
    String value,
    bool isAr, {
    bool isTotal = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: isTotal ? 18 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 18 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.bold,
              color: isTotal ? const Color(0xFFE30613) : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
