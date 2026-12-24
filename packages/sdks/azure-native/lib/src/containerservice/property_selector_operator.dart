import 'package:pulumi/pulumi.dart' as pulumi;

/// Operator specifies the relationship between a cluster's observed value of the specified property and the values given in the requirement.
enum PropertySelectorOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  gt("Gt"),
  ge("Ge"),
  eq("Eq"),
  ne("Ne"),
  lt("Lt"),
  le("Le");

  static PropertySelectorOperator fromValue(String value) => switch (value) {
    "Gt" => .gt,
    "Ge" => .ge,
    "Eq" => .eq,
    "Ne" => .ne,
    "Lt" => .lt,
    "Le" => .le,
    _ => throw ArgumentError('Unknown PropertySelectorOperator value: $value'),
  };
}
