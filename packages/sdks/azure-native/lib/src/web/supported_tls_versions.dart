import 'package:pulumi/pulumi.dart' as pulumi;

/// ScmMinTlsVersion: configures the minimum version of TLS required for SSL requests for SCM site
enum SupportedTlsVersions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  resource10("1.0"),
  resource11("1.1"),
  resource12("1.2"),
  resource13("1.3");

  static SupportedTlsVersions fromValue(String value) => switch (value) {
    "1.0" => .resource10,
    "1.1" => .resource11,
    "1.2" => .resource12,
    "1.3" => .resource13,
    _ => throw ArgumentError('Unknown SupportedTlsVersions value: $value'),
  };
}
