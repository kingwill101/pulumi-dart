import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of the Addon
enum AddOnStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  disabling("Disabling"),
  enabled("Enabled"),
  enabling("Enabling"),
  failed("Failed"),
  terminated("Terminated"),
  terminating("Terminating");

  static AddOnStatus fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Disabling" => .disabling,
    "Enabled" => .enabled,
    "Enabling" => .enabling,
    "Failed" => .failed,
    "Terminated" => .terminated,
    "Terminating" => .terminating,
    _ => throw ArgumentError('Unknown AddOnStatus value: $value'),
  };
}
