import 'package:pulumi/pulumi.dart' as pulumi;

/// The state of DNS security rule.
enum DnsSecurityRuleState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static DnsSecurityRuleState fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown DnsSecurityRuleState value: $value'),
  };
}
