import 'package:pulumi/pulumi.dart' as pulumi;

/// Which enforcement mode to use for the password policy.
enum GoogleCloudIdentitytoolkitAdminV2PasswordPolicyConfigPasswordPolicyEnforcementState(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  passwordPolicyEnforcementStateUnspecified(
    "PASSWORD_POLICY_ENFORCEMENT_STATE_UNSPECIFIED",
  ),
  off("OFF"),
  enforce("ENFORCE");

  static GoogleCloudIdentitytoolkitAdminV2PasswordPolicyConfigPasswordPolicyEnforcementState
  fromValue(String value) => switch (value) {
    "PASSWORD_POLICY_ENFORCEMENT_STATE_UNSPECIFIED" =>
      .passwordPolicyEnforcementStateUnspecified,
    "OFF" => .off,
    "ENFORCE" => .enforce,
    _ => throw ArgumentError(
      'Unknown GoogleCloudIdentitytoolkitAdminV2PasswordPolicyConfigPasswordPolicyEnforcementState value: $value',
    ),
  };
}
