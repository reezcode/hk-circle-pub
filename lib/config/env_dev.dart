import 'package:envied/envied.dart';

part 'env_dev.g.dart';

@Envied(path: '.env.dev')
abstract class EnvDev {
  @EnviedField(varName: 'BASE_URL', defaultValue: '', obfuscate: true)
  static String baseUrl = _EnvDev.baseUrl;
  @EnviedField(varName: 'SENTRY_DSN', defaultValue: '', obfuscate: true)
  static String sentryDsn = _EnvDev.sentryDsn;
}
