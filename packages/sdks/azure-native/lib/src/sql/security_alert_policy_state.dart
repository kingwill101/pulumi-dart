import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the state of the policy. If state is Enabled, storageEndpoint and storageAccountAccessKey are required.
enum SecurityAlertPolicyState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNew("New"),
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static SecurityAlertPolicyState fromValue(String value) => switch (value) {
    "New" => .valueNew,
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown SecurityAlertPolicyState value: $value'),
  };
}
