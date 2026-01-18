import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trust_task/core/user_data/user_repo_impl.dart';
import 'package:trust_task/core/user_data/user_state.dart';

class UserCubit extends Cubit<UserState> {
  final UserRepository UserRepo;
  String? guestId;

  UserCubit(this.UserRepo) : super(UserInitial());

  Future<void> getUserData() async {
    if (guestId != null && state is UserLoaded) {
      print("Guest ID already exists: $guestId");
      return;
    }
    emit(UserLoading());

    try {
      final user = await UserRepo.getUser();
      guestId = user.guestId;

      print("Success: Guest ID fetched: $guestId");

      try {
        await UserRepo.initUserCart(guestId!);
      } catch (cartError) {
        print("Cart might be already initialized");
      }

      emit(UserLoaded(guestId!));
    } catch (e) {
      print("Error fetching user: ${e.toString()}");
      emit(UserError(e.toString()));
    }
  }
}
