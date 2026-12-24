import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum EventCode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  instanceReboot("instance-reboot"),
  instanceRetirement("instance-retirement"),
  instanceStop("instance-stop"),
  systemMaintenance("system-maintenance"),
  systemReboot("system-reboot");

  static EventCode fromValue(String value) => switch (value) {
    "instance-reboot" => .instanceReboot,
    "instance-retirement" => .instanceRetirement,
    "instance-stop" => .instanceStop,
    "system-maintenance" => .systemMaintenance,
    "system-reboot" => .systemReboot,
    _ => throw ArgumentError('Unknown EventCode value: $value'),
  };
}
