import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the device model to use.
enum VirtualMachineDeviceModelType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  t1("T1"),
  t2("T2"),
  t3("T3");

  static VirtualMachineDeviceModelType fromValue(String value) =>
      switch (value) {
        "T1" => .t1,
        "T2" => .t2,
        "T3" => .t3,
        _ => throw ArgumentError(
          'Unknown VirtualMachineDeviceModelType value: $value',
        ),
      };
}
