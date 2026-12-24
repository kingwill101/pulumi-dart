import 'package:pulumi/pulumi.dart' as pulumi;

/// Field Deprecated, the value will be ignored if provided. The indicator of whether one of the specified CPU cores is isolated to run the emulator thread for this virtual machine.
enum VirtualMachineIsolateEmulatorThread(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTrue("True"),
  valueFalse("False");

  static VirtualMachineIsolateEmulatorThread fromValue(String value) =>
      switch (value) {
        "True" => .valueTrue,
        "False" => .valueFalse,
        _ => throw ArgumentError(
          'Unknown VirtualMachineIsolateEmulatorThread value: $value',
        ),
      };
}
