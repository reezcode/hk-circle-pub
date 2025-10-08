import 'package:dire_di_flutter/dire_di.dart';
import 'package:hk_circle/modules/login/domain/models/user_model.dart';
import 'package:hk_circle/modules/login/domain/repositories/login_repository.dart';

@UseCase()
class AuthenticateUseCase {
  @Autowired()
  late LoginRepository loginRepository;

  Future<UserModel> call(String username, String password) async {
    final response = await loginRepository.authenticate(
        username: username, password: password);
    final user = UserModel.mapToModel(response);

    return user;
  }
}
