import 'package:hk_circle/core/models/flavor_enum.dart';

class FlavorConfig {
  final Flavor flavor;
  final String baseUrl;
  final String sentryDsn;
  final Map<String, dynamic> additionalConfig;

  FlavorConfig({
    required this.flavor,
    required this.baseUrl,
    required this.sentryDsn,
    this.additionalConfig = const {},
  });
}
