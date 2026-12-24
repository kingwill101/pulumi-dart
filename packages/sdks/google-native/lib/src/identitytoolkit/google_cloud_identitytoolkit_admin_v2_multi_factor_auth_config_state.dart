import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether MultiFactor Authentication has been enabled for this project.
enum GoogleCloudIdentitytoolkitAdminV2MultiFactorAuthConfigState(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  disabled("DISABLED"),
  enabled("ENABLED"),
  mandatory("MANDATORY");

  static GoogleCloudIdentitytoolkitAdminV2MultiFactorAuthConfigState fromValue(
    String value,
  ) => switch (value) {
    "STATE_UNSPECIFIED" => .stateUnspecified,
    "DISABLED" => .disabled,
    "ENABLED" => .enabled,
    "MANDATORY" => .mandatory,
    _ => throw ArgumentError(
      'Unknown GoogleCloudIdentitytoolkitAdminV2MultiFactorAuthConfigState value: $value',
    ),
  };
}
