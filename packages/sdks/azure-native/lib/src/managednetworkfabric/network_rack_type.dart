import 'package:pulumi/pulumi.dart' as pulumi;

/// Network Rack SKU name.
enum NetworkRackType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAggregate("Aggregate"),
  valueCompute("Compute"),
  valueCombined("Combined");

  static NetworkRackType fromValue(String value) => switch (value) {
    "Aggregate" => .valueAggregate,
    "Compute" => .valueCompute,
    "Combined" => .valueCombined,
    _ => throw ArgumentError('Unknown NetworkRackType value: $value'),
  };
}
