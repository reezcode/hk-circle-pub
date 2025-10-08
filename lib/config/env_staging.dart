import 'package:envied/envied.dart';

part 'env_staging.g.dart';

@Envied(path: '.env.staging')
abstract class EnvStaging {
  @EnviedField(varName: 'BASE_URL', defaultValue: '', obfuscate: true)
  static String baseUrl = _EnvStaging.baseUrl;
  @EnviedField(varName: 'SENTRY_DSN', defaultValue: '', obfuscate: true)
  static String sentryDsn = _EnvStaging.sentryDsn;
}
