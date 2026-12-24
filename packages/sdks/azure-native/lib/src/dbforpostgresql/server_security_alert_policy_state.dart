import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the state of the policy, whether it is enabled or disabled.
enum ServerSecurityAlertPolicyState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static ServerSecurityAlertPolicyState fromValue(String value) =>
      switch (value) {
        "Enabled" => .valueEnabled,
        "Disabled" => .valueDisabled,
        _ => throw ArgumentError(
          'Unknown ServerSecurityAlertPolicyState value: $value',
        ),
      };
}
