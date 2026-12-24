import 'package:pulumi/pulumi.dart' as pulumi;

/// Security (HTTPS) enforcement for this URL.
enum UrlMapSecurityLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  secureUnspecified("SECURE_UNSPECIFIED"),
  secureDefault("SECURE_DEFAULT"),
  secureNever("SECURE_NEVER"),
  secureOptional("SECURE_OPTIONAL"),
  secureAlways("SECURE_ALWAYS");

  static UrlMapSecurityLevel fromValue(String value) => switch (value) {
    "SECURE_UNSPECIFIED" => .secureUnspecified,
    "SECURE_DEFAULT" => .secureDefault,
    "SECURE_NEVER" => .secureNever,
    "SECURE_OPTIONAL" => .secureOptional,
    "SECURE_ALWAYS" => .secureAlways,
    _ => throw ArgumentError('Unknown UrlMapSecurityLevel value: $value'),
  };
}
