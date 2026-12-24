import 'package:pulumi/pulumi.dart' as pulumi;

/// Desired enablement state of the Defender For Servers service.
enum DesiredEnablementState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enable("Enable"),
  disable("Disable");

  static DesiredEnablementState fromValue(String value) => switch (value) {
    "Enable" => .enable,
    "Disable" => .disable,
    _ => throw ArgumentError('Unknown DesiredEnablementState value: $value'),
  };
}
