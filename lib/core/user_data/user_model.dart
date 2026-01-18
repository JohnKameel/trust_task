class UserModel {
  final String guestId;

  UserModel({required this.guestId});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(guestId: json['guest_id']);
  }
}
