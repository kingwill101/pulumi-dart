import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies whether the port is enabled for a serial console connection.
enum SerialPortState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("enabled"),
  valueDisabled("disabled");

  static SerialPortState fromValue(String value) => switch (value) {
    "enabled" => .valueEnabled,
    "disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown SerialPortState value: $value'),
  };
}
