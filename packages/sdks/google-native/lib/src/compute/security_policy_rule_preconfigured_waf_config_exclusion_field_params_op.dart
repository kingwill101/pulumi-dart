import 'package:pulumi/pulumi.dart' as pulumi;

/// The match operator for the field.
enum SecurityPolicyRulePreconfiguredWafConfigExclusionFieldParamsOp(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  contains("CONTAINS"),
  endsWith("ENDS_WITH"),
  equals("EQUALS"),
  equalsAny("EQUALS_ANY"),
  startsWith("STARTS_WITH");

  static SecurityPolicyRulePreconfiguredWafConfigExclusionFieldParamsOp
  fromValue(String value) => switch (value) {
    "CONTAINS" => .contains,
    "ENDS_WITH" => .endsWith,
    "EQUALS" => .equals,
    "EQUALS_ANY" => .equalsAny,
    "STARTS_WITH" => .startsWith,
    _ => throw ArgumentError(
      'Unknown SecurityPolicyRulePreconfiguredWafConfigExclusionFieldParamsOp value: $value',
    ),
  };
}
