import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trust_task/features/cart/data/models/cart_req.dart';
import 'package:trust_task/features/cart/data/repos/cart_repo_impl.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final CartRepository cartRepo;

  CartCubit(this.cartRepo) : super(CartInitial());

  Future<void> getCartItems(String guestId) async {
    emit(CartLoading());
    try {
      final cart = await cartRepo.getCart(guestId);

      if (cart.items.isEmpty) {
        emit(CartEmpty());
      } else {
        emit(CartLoaded(cart));
      }
    } catch (e) {
      emit(CartError("Failed to load cart items"));
      print(e);
    }
  }

  Future<void> addItemToCart(AddToCartRequest request) async {
    emit(CartLoading());

    try {
      await cartRepo.addToCart(request);

      await getCartItems(request.guestId);
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }
}
