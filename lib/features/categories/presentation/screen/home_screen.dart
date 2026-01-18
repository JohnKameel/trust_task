import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:trust_task/core/di/service_locator.dart';
import 'package:trust_task/core/routing/app_router.dart';
import 'package:trust_task/core/user_data/locale_cubit.dart';
import 'package:trust_task/core/user_data/user_cubit.dart';
import 'package:trust_task/features/cart/data/models/cart_req.dart';
import 'package:trust_task/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:trust_task/features/categories/presentation/cubit/home_cubit.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  int _selectedCategoryIndex = 0;
  final double _stickyHeaderHeight = 80.0;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToCategory(int index, List<dynamic> categories) {
    setState(() => _selectedCategoryIndex = index);
    double offset = 0.0;
    for (int i = 0; i < index; i++) {
      double sectionHeaderHeight = 70.0;
      double mealsHeight = categories[i].products.length * 110.0;
      offset += sectionHeaderHeight + mealsHeight;
    }
    _scrollController.animateTo(
      offset,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.watch<LocaleCubit>().state;
    bool isAr = locale.languageCode == 'ar';

    return BlocProvider(
      create: (_) => sl<HomeCubit>()..fetchCategories(),
      child: Scaffold(
        backgroundColor: const Color(0xFFF9F3EE),
        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.red),
              );
            } else if (state is HomeError) {
              return Center(child: Text(state.message));
            } else if (state is HomeLoaded) {
              return CustomScrollView(
                controller: _scrollController,
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverAppBar(
                    backgroundColor: const Color(0xFFF9F3EE),
                    pinned: true,
                    elevation: 0,
                    scrolledUnderElevation: 0,
                    toolbarHeight: _stickyHeaderHeight,
                    flexibleSpace: FlexibleSpaceBar(
                      background: Container(
                        padding: const EdgeInsets.only(top: 40),
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: state.categories.length,
                          itemBuilder: (context, index) {
                            final cat = state.categories[index];
                            bool isSelected = _selectedCategoryIndex == index;
                            return GestureDetector(
                              onTap: () =>
                                  _scrollToCategory(index, state.categories),
                              child: _buildCategoryTab(
                                isAr ? cat.nameAr : cat.nameEn,
                                isSelected,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final category = state.categories[index];
                      if (category.products.isEmpty) {
                        return const SizedBox.shrink();
                      }
                      return Column(
                        crossAxisAlignment: isAr
                            ? CrossAxisAlignment.end
                            : CrossAxisAlignment.start,
                        children: [
                          _buildSectionHeader(
                            isAr ? category.nameAr : category.nameEn,
                            isAr,
                          ),
                          ...category.products
                              .map(
                                (meal) => _buildMealCard(context, meal, isAr),
                              )
                              .toList(),
                        ],
                      );
                    }, childCount: state.categories.length),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 120)),
                ],
              );
            }
            return const SizedBox();
          },
        ),
        bottomNavigationBar: _buildBottomNav(),
        floatingActionButton: _buildCartFab(),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      ),
    );
  }

  Widget _buildMealCard(BuildContext context, dynamic meal, bool isAr) {
    return GestureDetector(
      onTap: () {
        context.push(AppRouter.kProductDetails, extra: meal.id);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        height: 100,
        child: Stack(
          alignment: isAr ? Alignment.centerRight : Alignment.centerLeft,
          children: [
            Container(
              width: double.infinity,
              margin: EdgeInsets.only(
                right: isAr ? 15 : 0,
                left: isAr ? 0 : 15,
              ),
              padding: EdgeInsets.only(
                right: isAr ? 110 : 15,
                left: isAr ? 15 : 110,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isAr ? meal.nameAr : meal.nameEn,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "${meal.price} ${isAr ? 'ج.م' : 'EGP'}",
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              right: isAr ? 0 : null,
              left: isAr ? null : 0,
              child: Hero(
                tag: 'meal_${meal.id}',
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.network(
                    meal.image,
                    width: 105,
                    height: 105,
                    fit: BoxFit.cover,
                    errorBuilder: (context, e, s) => Container(
                      width: 105,
                      height: 105,
                      color: Colors.grey[200],
                      child: const Icon(Icons.fastfood),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: isAr ? 10 : null,
              right: isAr ? null : 10,
              child: GestureDetector(
                onTap: () {
                  final guestId = context.read<UserCubit>().guestId;
                  if (guestId == null) {
                    return;
                  }
                  final request = AddToCartRequest(
                    guestId: guestId,
                    items: [
                      CartItemRequest(
                        productId: meal.id,
                        quantity: 1,
                        addons: [],
                      ),
                    ],
                  );
                  context.read<CartCubit>().addItemToCart(request);
                },
                child: Container(
                  padding: const EdgeInsets.all(5),
                  decoration: const BoxDecoration(
                    color: Color(0xFFE30613),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.add, color: Colors.white, size: 26),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryTab(String name, bool isSelected) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 15),
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFE30613) : Colors.white,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Center(
        child: Text(
          name,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.red,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, bool isAr) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      alignment: isAr ? Alignment.centerRight : Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildBottomNav() {
    final locale = context.watch<LocaleCubit>().state;
    bool isAr = locale.languageCode == 'ar';

    return BottomAppBar(
      height: 70,
      shape: const CircularNotchedRectangle(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          GestureDetector(
            onTap: () {
              context.read<LocaleCubit>().changeLanguage(isAr ? 'en' : 'ar');
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFF321B13), width: 1.5),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                isAr ? "EN" : "AR",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF321B13),
                  fontSize: 14,
                ),
              ),
            ),
          ),
          const Icon(Icons.percent),
          const SizedBox(width: 40),
          const Icon(Icons.menu_book, color: Color(0xFF321B13)),
          const Icon(Icons.home_outlined),
        ],
      ),
    );
  }

  Widget _buildCartFab() {
    return FloatingActionButton(
      backgroundColor: const Color(0xFF321B13),
      onPressed: () {
        context.push(AppRouter.kCart);
      },
      child: const Icon(Icons.shopping_basket_outlined, color: Colors.white),
    );
  }
}
