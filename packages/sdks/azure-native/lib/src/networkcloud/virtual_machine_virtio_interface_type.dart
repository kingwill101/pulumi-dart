import 'package:pulumi/pulumi.dart' as pulumi;

/// Field Deprecated, use virtualizationModel instead. The type of the virtio interface.
enum VirtualMachineVirtioInterfaceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueModern("Modern"),
  valueTransitional("Transitional");

  static VirtualMachineVirtioInterfaceType fromValue(String value) =>
      switch (value) {
        "Modern" => .valueModern,
        "Transitional" => .valueTransitional,
        _ => throw ArgumentError(
          'Unknown VirtualMachineVirtioInterfaceType value: $value',
        ),
      };
}
