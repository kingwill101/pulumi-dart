import 'package:pulumi/pulumi.dart' as pulumi;

/// Selects the boot method for the virtual machine.
enum VirtualMachineBootMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUEFI("UEFI"),
  valueBIOS("BIOS");

  static VirtualMachineBootMethod fromValue(String value) => switch (value) {
    "UEFI" => .valueUEFI,
    "BIOS" => .valueBIOS,
    _ => throw ArgumentError('Unknown VirtualMachineBootMethod value: $value'),
  };
}
