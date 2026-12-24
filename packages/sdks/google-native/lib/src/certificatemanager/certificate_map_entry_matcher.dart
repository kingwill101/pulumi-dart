import 'package:pulumi/pulumi.dart' as pulumi;

/// A predefined matcher for particular cases, other than SNI selection.
enum CertificateMapEntryMatcher(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  matcherUnspecified("MATCHER_UNSPECIFIED"),
  primary("PRIMARY");

  static CertificateMapEntryMatcher fromValue(String value) => switch (value) {
    "MATCHER_UNSPECIFIED" => .matcherUnspecified,
    "PRIMARY" => .primary,
    _ => throw ArgumentError(
      'Unknown CertificateMapEntryMatcher value: $value',
    ),
  };
}
