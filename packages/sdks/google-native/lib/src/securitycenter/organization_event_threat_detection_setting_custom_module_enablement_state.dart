import 'package:pulumi/pulumi.dart' as pulumi;

/// The state of enablement for the module at the given level of the hierarchy.
enum OrganizationEventThreatDetectionSettingCustomModuleEnablementState(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  enablementStateUnspecified("ENABLEMENT_STATE_UNSPECIFIED"),
  enabled("ENABLED"),
  disabled("DISABLED");

  static OrganizationEventThreatDetectionSettingCustomModuleEnablementState
  fromValue(String value) => switch (value) {
    "ENABLEMENT_STATE_UNSPECIFIED" => .enablementStateUnspecified,
    "ENABLED" => .enabled,
    "DISABLED" => .disabled,
    _ => throw ArgumentError(
      'Unknown OrganizationEventThreatDetectionSettingCustomModuleEnablementState value: $value',
    ),
  };
}
