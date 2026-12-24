import 'package:pulumi/pulumi.dart' as pulumi;

/// The enablement state of the custom module.
enum ProjectSecurityHealthAnalyticsSettingCustomModuleEnablementState(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  enablementStateUnspecified("ENABLEMENT_STATE_UNSPECIFIED"),
  enabled("ENABLED"),
  disabled("DISABLED"),
  inherited("INHERITED");

  static ProjectSecurityHealthAnalyticsSettingCustomModuleEnablementState
  fromValue(String value) => switch (value) {
    "ENABLEMENT_STATE_UNSPECIFIED" => .enablementStateUnspecified,
    "ENABLED" => .enabled,
    "DISABLED" => .disabled,
    "INHERITED" => .inherited,
    _ => throw ArgumentError(
      'Unknown ProjectSecurityHealthAnalyticsSettingCustomModuleEnablementState value: $value',
    ),
  };
}
