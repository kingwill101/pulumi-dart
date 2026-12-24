import 'package:pulumi/pulumi.dart' as pulumi;

/// Placement Policy type
enum PlacementPolicyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  vmVm("VmVm"),
  vmHost("VmHost");

  static PlacementPolicyType fromValue(String value) => switch (value) {
    "VmVm" => .vmVm,
    "VmHost" => .vmHost,
    _ => throw ArgumentError('Unknown PlacementPolicyType value: $value'),
  };
}
