import 'package:pulumi/pulumi.dart' as pulumi;

/// Operator represents a key's relationship to the value. Valid operators are Exists and Equal. Defaults to Equal. Exists is equivalent to wildcard for value, so that a ClusterResourcePlacement can tolerate all taints of a particular category.
enum TolerationOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  exists("Exists"),
  equal("Equal");

  static TolerationOperator fromValue(String value) => switch (value) {
    "Exists" => .exists,
    "Equal" => .equal,
    _ => throw ArgumentError('Unknown TolerationOperator value: $value'),
  };
}
