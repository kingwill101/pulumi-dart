import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether to enable use of this rule. Permitted values are 'Enabled' or 'Disabled'
enum RoutingRuleEnabledState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static RoutingRuleEnabledState fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown RoutingRuleEnabledState value: $value'),
  };
}
