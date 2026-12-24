import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the state of the policy, whether it is enabled or disabled or a policy has not been applied yet on the specific database.
enum SecurityAlertsPolicyState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static SecurityAlertsPolicyState fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown SecurityAlertsPolicyState value: $value'),
  };
}
