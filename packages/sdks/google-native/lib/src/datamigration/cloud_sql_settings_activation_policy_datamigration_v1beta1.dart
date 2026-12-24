import 'package:pulumi/pulumi.dart' as pulumi;

/// The activation policy specifies when the instance is activated; it is applicable only when the instance state is 'RUNNABLE'. Valid values: 'ALWAYS': The instance is on, and remains so even in the absence of connection requests. `NEVER`: The instance is off; it is not activated, even if a connection request arrives.
enum CloudSqlSettingsActivationPolicyDatamigrationV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  sqlActivationPolicyUnspecified("SQL_ACTIVATION_POLICY_UNSPECIFIED"),
  always("ALWAYS"),
  never_("NEVER");

  static CloudSqlSettingsActivationPolicyDatamigrationV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "SQL_ACTIVATION_POLICY_UNSPECIFIED" => .sqlActivationPolicyUnspecified,
    "ALWAYS" => .always,
    "NEVER" => .never_,
    _ => throw ArgumentError(
      'Unknown CloudSqlSettingsActivationPolicyDatamigrationV1beta1 value: $value',
    ),
  };
}
