import 'package:pulumi/pulumi.dart' as pulumi;

/// The scope for the virtual machine affinity or anti-affinity placement hint. It should always be "Machine" in the case of node affinity.
enum VirtualMachinePlacementHintPodAffinityScope(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  valueRack("Rack"),
  valueMachine("Machine");

  static VirtualMachinePlacementHintPodAffinityScope fromValue(String value) =>
      switch (value) {
        "Rack" => .valueRack,
        "Machine" => .valueMachine,
        _ => throw ArgumentError(
          'Unknown VirtualMachinePlacementHintPodAffinityScope value: $value',
        ),
      };
}
