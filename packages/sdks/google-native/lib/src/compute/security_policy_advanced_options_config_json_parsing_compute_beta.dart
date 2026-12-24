import 'package:pulumi/pulumi.dart' as pulumi;

enum SecurityPolicyAdvancedOptionsConfigJsonParsingComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  disabled("DISABLED"),
  standard("STANDARD"),
  standardWithGraphql("STANDARD_WITH_GRAPHQL");

  static SecurityPolicyAdvancedOptionsConfigJsonParsingComputeBeta fromValue(
    String value,
  ) => switch (value) {
    "DISABLED" => .disabled,
    "STANDARD" => .standard,
    "STANDARD_WITH_GRAPHQL" => .standardWithGraphql,
    _ => throw ArgumentError(
      'Unknown SecurityPolicyAdvancedOptionsConfigJsonParsingComputeBeta value: $value',
    ),
  };
}
