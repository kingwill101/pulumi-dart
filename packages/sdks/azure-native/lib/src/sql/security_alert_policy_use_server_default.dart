import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies whether to use the default server policy.
enum SecurityAlertPolicyUseServerDefault(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static SecurityAlertPolicyUseServerDefault fromValue(String value) =>
      switch (value) {
        "Enabled" => .valueEnabled,
        "Disabled" => .valueDisabled,
        _ => throw ArgumentError(
          'Unknown SecurityAlertPolicyUseServerDefault value: $value',
        ),
      };
}
