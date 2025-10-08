import 'package:envied/envied.dart';

part 'env_prod.g.dart';

@Envied(path: '.env.prod')
abstract class EnvProd {
  @EnviedField(varName: 'BASE_URL', defaultValue: '', obfuscate: true)
  static String baseUrl = _EnvProd.baseUrl;
  @EnviedField(varName: 'SENTRY_DSN', defaultValue: '', obfuscate: true)
  static String sentryDsn = _EnvProd.sentryDsn;
}
