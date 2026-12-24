import 'package:pulumi/pulumi.dart' as pulumi;

/// Security level configure whether the function only accepts https. This configuration is only applicable to 1st Gen functions with Http trigger. By default https is optional for 1st Gen functions; 2nd Gen functions are https ONLY.
enum ServiceConfigSecurityLevelCloudfunctionsV2alpha(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  securityLevelUnspecified("SECURITY_LEVEL_UNSPECIFIED"),
  secureAlways("SECURE_ALWAYS"),
  secureOptional("SECURE_OPTIONAL");

  static ServiceConfigSecurityLevelCloudfunctionsV2alpha fromValue(
    String value,
  ) => switch (value) {
    "SECURITY_LEVEL_UNSPECIFIED" => .securityLevelUnspecified,
    "SECURE_ALWAYS" => .secureAlways,
    "SECURE_OPTIONAL" => .secureOptional,
    _ => throw ArgumentError(
      'Unknown ServiceConfigSecurityLevelCloudfunctionsV2alpha value: $value',
    ),
  };
}
