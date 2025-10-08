import 'package:hk_circle/modules/login/data/entity/login_response.dart';

abstract class LoginRepository {
  Future<LoginResponse> authenticate({
    required String username,
    required String password,
  });
}
