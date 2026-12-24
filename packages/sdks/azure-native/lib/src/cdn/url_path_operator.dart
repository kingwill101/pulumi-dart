import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes operator to be matched
enum UrlPathOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  any("Any"),
  equal("Equal"),
  contains("Contains"),
  beginsWith("BeginsWith"),
  endsWith("EndsWith"),
  lessThan("LessThan"),
  lessThanOrEqual("LessThanOrEqual"),
  greaterThan("GreaterThan"),
  greaterThanOrEqual("GreaterThanOrEqual"),
  wildcard("Wildcard"),
  regEx("RegEx");

  static UrlPathOperator fromValue(String value) => switch (value) {
    "Any" => .any,
    "Equal" => .equal,
    "Contains" => .contains,
    "BeginsWith" => .beginsWith,
    "EndsWith" => .endsWith,
    "LessThan" => .lessThan,
    "LessThanOrEqual" => .lessThanOrEqual,
    "GreaterThan" => .greaterThan,
    "GreaterThanOrEqual" => .greaterThanOrEqual,
    "Wildcard" => .wildcard,
    "RegEx" => .regEx,
    _ => throw ArgumentError('Unknown UrlPathOperator value: $value'),
  };
}
