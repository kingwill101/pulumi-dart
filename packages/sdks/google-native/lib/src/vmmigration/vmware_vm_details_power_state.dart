import 'package:pulumi/pulumi.dart' as pulumi;

/// The power state of the VM at the moment list was taken.
enum VmwareVmDetailsPowerState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  powerStateUnspecified("POWER_STATE_UNSPECIFIED"),
  on("ON"),
  off("OFF"),
  suspended("SUSPENDED");

  static VmwareVmDetailsPowerState fromValue(String value) => switch (value) {
    "POWER_STATE_UNSPECIFIED" => .powerStateUnspecified,
    "ON" => .on,
    "OFF" => .off,
    "SUSPENDED" => .suspended,
    _ => throw ArgumentError('Unknown VmwareVmDetailsPowerState value: $value'),
  };
}
