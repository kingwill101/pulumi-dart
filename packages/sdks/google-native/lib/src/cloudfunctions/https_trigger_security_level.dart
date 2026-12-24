import 'package:pulumi/pulumi.dart' as pulumi;

/// The security level for the function.
enum HttpsTriggerSecurityLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  securityLevelUnspecified("SECURITY_LEVEL_UNSPECIFIED"),
  secureAlways("SECURE_ALWAYS"),
  secureOptional("SECURE_OPTIONAL");

  static HttpsTriggerSecurityLevel fromValue(String value) => switch (value) {
    "SECURITY_LEVEL_UNSPECIFIED" => .securityLevelUnspecified,
    "SECURE_ALWAYS" => .secureAlways,
    "SECURE_OPTIONAL" => .secureOptional,
    _ => throw ArgumentError('Unknown HttpsTriggerSecurityLevel value: $value'),
  };
}
