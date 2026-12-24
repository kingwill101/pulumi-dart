import 'package:pulumi/pulumi.dart' as pulumi;

/// The IP allocation mechanism for the virtual machine.
/// Dynamic and Static are only valid for l3Network which may also specify Disabled.
/// Otherwise, Disabled is the only permitted value.
enum VirtualMachineIPAllocationMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDynamic("Dynamic"),
  valueStatic("Static"),
  valueDisabled("Disabled");

  static VirtualMachineIPAllocationMethod fromValue(String value) =>
      switch (value) {
        "Dynamic" => .valueDynamic,
        "Static" => .valueStatic,
        "Disabled" => .valueDisabled,
        _ => throw ArgumentError(
          'Unknown VirtualMachineIPAllocationMethod value: $value',
        ),
      };
}
