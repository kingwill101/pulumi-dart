import 'package:pulumi/pulumi.dart' as pulumi;

/// Operator used in the filtering condition.
enum SliConditionOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  equal("eq"),
  notEqual("ne"),
  lessThan("lt"),
  lessThanOrEqual("lte"),
  greaterThan("gt"),
  greaterThanOrEqual("gte"),
  in_("in"),
  notIn("notin"),
  startsWith("startswith"),
  notStartsWith("notstartswith"),
  contains("contains"),
  notContains("notcontains");

  static SliConditionOperator fromValue(String value) => switch (value) {
    "eq" => .equal,
    "ne" => .notEqual,
    "lt" => .lessThan,
    "lte" => .lessThanOrEqual,
    "gt" => .greaterThan,
    "gte" => .greaterThanOrEqual,
    "in" => .in_,
    "notin" => .notIn,
    "startswith" => .startsWith,
    "notstartswith" => .notStartsWith,
    "contains" => .contains,
    "notcontains" => .notContains,
    _ => throw ArgumentError('Unknown SliConditionOperator value: $value'),
  };
}
