import 'package:pulumi/pulumi.dart' as pulumi;

/// The specification of whether this hint supports affinity or anti-affinity with the referenced resources.
enum VirtualMachinePlacementHintType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAffinity("Affinity"),
  valueAntiAffinity("AntiAffinity");

  static VirtualMachinePlacementHintType fromValue(String value) =>
      switch (value) {
        "Affinity" => .valueAffinity,
        "AntiAffinity" => .valueAntiAffinity,
        _ => throw ArgumentError(
          'Unknown VirtualMachinePlacementHintType value: $value',
        ),
      };
}
