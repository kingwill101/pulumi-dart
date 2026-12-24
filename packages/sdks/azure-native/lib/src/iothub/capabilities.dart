import 'package:pulumi/pulumi.dart' as pulumi;

/// The capabilities and features enabled for the IoT hub.
enum Capabilities(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueDeviceManagement("DeviceManagement");

  static Capabilities fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "DeviceManagement" => .valueDeviceManagement,
    _ => throw ArgumentError('Unknown Capabilities value: $value'),
  };
}
