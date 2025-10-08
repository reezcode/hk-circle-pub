import 'package:hk_circle/modules/login/data/entity/login_response.dart';

class UserModel {
  final int id;
  final String name;
  final String email;
  final String token;
  final int userAccessId;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.token,
    required this.userAccessId,
  });

  factory UserModel.mapToModel(LoginResponse map) {
    return UserModel(
      id: map.user?.id ?? 0,
      name: map.user?.nama ?? '',
      email: map.user?.email ?? '',
      token: map.token ?? '',
      userAccessId: map.userAccess?.id ?? 0,
    );
  }
}
