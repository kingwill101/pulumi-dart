import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the desired state of virtual machines in the pool.
enum VirtualMachineState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  running("Running"),
  deallocated("Deallocated");

  static VirtualMachineState fromValue(String value) => switch (value) {
    "Running" => .running,
    "Deallocated" => .deallocated,
    _ => throw ArgumentError('Unknown VirtualMachineState value: $value'),
  };
}
