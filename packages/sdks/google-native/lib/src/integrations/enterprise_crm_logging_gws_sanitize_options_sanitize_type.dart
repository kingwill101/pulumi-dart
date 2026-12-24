import 'package:pulumi/pulumi.dart' as pulumi;

enum EnterpriseCrmLoggingGwsSanitizeOptionsSanitizeType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  sanitizeTypeUnspecified("SANITIZE_TYPE_UNSPECIFIED"),
  scrub("SCRUB"),
  anonymize("ANONYMIZE"),
  anonymizeLimitedRepeatable("ANONYMIZE_LIMITED_REPEATABLE"),
  obfuscate("OBFUSCATE"),
  encrypt("ENCRYPT"),
  doNotSanitize("DO_NOT_SANITIZE");

  static EnterpriseCrmLoggingGwsSanitizeOptionsSanitizeType fromValue(
    String value,
  ) => switch (value) {
    "SANITIZE_TYPE_UNSPECIFIED" => .sanitizeTypeUnspecified,
    "SCRUB" => .scrub,
    "ANONYMIZE" => .anonymize,
    "ANONYMIZE_LIMITED_REPEATABLE" => .anonymizeLimitedRepeatable,
    "OBFUSCATE" => .obfuscate,
    "ENCRYPT" => .encrypt,
    "DO_NOT_SANITIZE" => .doNotSanitize,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmLoggingGwsSanitizeOptionsSanitizeType value: $value',
    ),
  };
}
