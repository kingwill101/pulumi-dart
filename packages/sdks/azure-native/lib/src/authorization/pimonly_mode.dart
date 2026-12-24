import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines whether the setting is enabled, disabled or report only.
enum PIMOnlyMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled"),
  reportOnly("ReportOnly");

  static PIMOnlyMode fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    "ReportOnly" => .reportOnly,
    _ => throw ArgumentError('Unknown PIMOnlyMode value: $value'),
  };
}
