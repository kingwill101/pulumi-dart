import 'package:pulumi/pulumi.dart' as pulumi;

/// The power state of the VM at the moment list was taken.
enum VmwareVmDetailsPowerStateVmmigrationV1alpha1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  powerStateUnspecified("POWER_STATE_UNSPECIFIED"),
  on("ON"),
  off("OFF"),
  suspended("SUSPENDED");

  static VmwareVmDetailsPowerStateVmmigrationV1alpha1 fromValue(String value) =>
      switch (value) {
        "POWER_STATE_UNSPECIFIED" => .powerStateUnspecified,
        "ON" => .on,
        "OFF" => .off,
        "SUSPENDED" => .suspended,
        _ => throw ArgumentError(
          'Unknown VmwareVmDetailsPowerStateVmmigrationV1alpha1 value: $value',
        ),
      };
}
