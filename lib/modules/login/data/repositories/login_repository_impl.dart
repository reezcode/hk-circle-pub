import 'package:dire_di_flutter/dire_di.dart';
import 'package:hk_circle/modules/login/data/entity/login_response.dart';
import 'package:hk_circle/modules/login/data/sources/local/login_local_datasource.dart';
import 'package:hk_circle/modules/login/domain/repositories/login_repository.dart';

import '../sources/remote/login_remote_datasource.dart';

@Repository()
class LoginRepositoryImpl implements LoginRepository {
  @Autowired()
  late LoginDatasource loginDatasource;

  @Autowired()
  late LoginLocalDatasource loginLocalDatasource;

  @override
  Future<LoginResponse> authenticate({
    required String username,
    required String password,
  }) {
    return loginDatasource
        .authenticate(username: username, password: password)
        .then((response) async {
      await loginLocalDatasource.saveToken(response.token ?? '');
      return response;
    });
  }
}
