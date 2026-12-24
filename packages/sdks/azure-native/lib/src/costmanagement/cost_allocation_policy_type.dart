import 'package:pulumi/pulumi.dart' as pulumi;

/// Method of cost allocation for the rule
enum CostAllocationPolicyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFixedProportion("FixedProportion");

  static CostAllocationPolicyType fromValue(String value) => switch (value) {
    "FixedProportion" => .valueFixedProportion,
    _ => throw ArgumentError('Unknown CostAllocationPolicyType value: $value'),
  };
}
