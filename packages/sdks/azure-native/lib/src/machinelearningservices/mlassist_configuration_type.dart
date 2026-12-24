import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Indicates whether MLAssist feature is enabled.
enum MLAssistConfigurationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static MLAssistConfigurationType fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown MLAssistConfigurationType value: $value'),
  };
}
