import 'package:pulumi/pulumi.dart' as pulumi;

/// The value that indicates whether the policy is enabled or not.
enum AzureADAuthenticationAsArmPolicyStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("enabled"),
  valueDisabled("disabled");

  static AzureADAuthenticationAsArmPolicyStatus fromValue(String value) =>
      switch (value) {
        "enabled" => .valueEnabled,
        "disabled" => .valueDisabled,
        _ => throw ArgumentError(
          'Unknown AzureADAuthenticationAsArmPolicyStatus value: $value',
        ),
      };
}
