import 'package:pulumi/pulumi.dart' as pulumi;

enum EnterpriseCrmLoggingGwsSanitizeOptionsPrivacy(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  privacyTypeUnspecified("PRIVACY_TYPE_UNSPECIFIED"),
  notPii("NOT_PII"),
  pii("PII"),
  spii("SPII"),
  unsure("UNSURE");

  static EnterpriseCrmLoggingGwsSanitizeOptionsPrivacy fromValue(
    String value,
  ) => switch (value) {
    "PRIVACY_TYPE_UNSPECIFIED" => .privacyTypeUnspecified,
    "NOT_PII" => .notPii,
    "PII" => .pii,
    "SPII" => .spii,
    "UNSURE" => .unsure,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmLoggingGwsSanitizeOptionsPrivacy value: $value',
    ),
  };
}
