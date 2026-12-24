import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the state of the MultiFactor Authentication type.
enum GoogleCloudIdentitytoolkitAdminV2ProviderConfigState(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  mfaStateUnspecified("MFA_STATE_UNSPECIFIED"),
  disabled("DISABLED"),
  enabled("ENABLED"),
  mandatory("MANDATORY");

  static GoogleCloudIdentitytoolkitAdminV2ProviderConfigState fromValue(
    String value,
  ) => switch (value) {
    "MFA_STATE_UNSPECIFIED" => .mfaStateUnspecified,
    "DISABLED" => .disabled,
    "ENABLED" => .enabled,
    "MANDATORY" => .mandatory,
    _ => throw ArgumentError(
      'Unknown GoogleCloudIdentitytoolkitAdminV2ProviderConfigState value: $value',
    ),
  };
}
