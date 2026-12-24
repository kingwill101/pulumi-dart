import 'package:pulumi/pulumi.dart' as pulumi;

/// The state of forwarding rule.
enum ForwardingRuleState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static ForwardingRuleState fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown ForwardingRuleState value: $value'),
  };
}
