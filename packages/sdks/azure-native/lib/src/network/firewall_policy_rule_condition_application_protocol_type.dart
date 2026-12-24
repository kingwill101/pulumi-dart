import 'package:pulumi/pulumi.dart' as pulumi;

/// Protocol type.
enum FirewallPolicyRuleConditionApplicationProtocolType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  valueHttp("Http"),
  valueHttps("Https");

  static FirewallPolicyRuleConditionApplicationProtocolType fromValue(
    String value,
  ) => switch (value) {
    "Http" => .valueHttp,
    "Https" => .valueHttps,
    _ => throw ArgumentError(
      'Unknown FirewallPolicyRuleConditionApplicationProtocolType value: $value',
    ),
  };
}
