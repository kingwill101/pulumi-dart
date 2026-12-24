import 'package:pulumi/pulumi.dart' as pulumi;

/// How tasks should be distributed across compute nodes.
enum ComputeNodeFillType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  spread("Spread"),
  pack("Pack");

  static ComputeNodeFillType fromValue(String value) => switch (value) {
    "Spread" => .spread,
    "Pack" => .pack,
    _ => throw ArgumentError('Unknown ComputeNodeFillType value: $value'),
  };
}
