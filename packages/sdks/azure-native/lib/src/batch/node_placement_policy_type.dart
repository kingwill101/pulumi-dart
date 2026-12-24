import 'package:pulumi/pulumi.dart' as pulumi;

/// Allocation policy used by Batch Service to provision the nodes. If not specified, Batch will use the regional policy.
enum NodePlacementPolicyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  regional("Regional"),
  zonal("Zonal");

  static NodePlacementPolicyType fromValue(String value) => switch (value) {
    "Regional" => .regional,
    "Zonal" => .zonal,
    _ => throw ArgumentError('Unknown NodePlacementPolicyType value: $value'),
  };
}
