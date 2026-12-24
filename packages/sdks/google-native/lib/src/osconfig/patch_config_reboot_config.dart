import 'package:pulumi/pulumi.dart' as pulumi;

/// Post-patch reboot settings.
enum PatchConfigRebootConfig(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  rebootConfigUnspecified("REBOOT_CONFIG_UNSPECIFIED"),
  default_("DEFAULT"),
  always("ALWAYS"),
  never_("NEVER");

  static PatchConfigRebootConfig fromValue(String value) => switch (value) {
    "REBOOT_CONFIG_UNSPECIFIED" => .rebootConfigUnspecified,
    "DEFAULT" => .default_,
    "ALWAYS" => .always,
    "NEVER" => .never_,
    _ => throw ArgumentError('Unknown PatchConfigRebootConfig value: $value'),
  };
}
