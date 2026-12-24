import 'package:pulumi/pulumi.dart' as pulumi;

/// The activation policy specifies when the instance is activated; it is applicable only when the instance state is RUNNABLE. Valid values: * `ALWAYS`: The instance is on, and remains so even in the absence of connection requests. * `NEVER`: The instance is off; it is not activated, even if a connection request arrives.
enum SettingsActivationPolicySqladminV1beta4(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sqlActivationPolicyUnspecified("SQL_ACTIVATION_POLICY_UNSPECIFIED"),
  always("ALWAYS"),
  never_("NEVER"),
  onDemand("ON_DEMAND");

  static SettingsActivationPolicySqladminV1beta4 fromValue(String value) =>
      switch (value) {
        "SQL_ACTIVATION_POLICY_UNSPECIFIED" => .sqlActivationPolicyUnspecified,
        "ALWAYS" => .always,
        "NEVER" => .never_,
        "ON_DEMAND" => .onDemand,
        _ => throw ArgumentError(
          'Unknown SettingsActivationPolicySqladminV1beta4 value: $value',
        ),
      };
}
