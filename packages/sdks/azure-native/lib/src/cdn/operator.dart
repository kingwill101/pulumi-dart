import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes operator to be matched
enum Operator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  any("Any"),
  iPMatch("IPMatch"),
  geoMatch("GeoMatch"),
  equal("Equal"),
  contains("Contains"),
  lessThan("LessThan"),
  greaterThan("GreaterThan"),
  lessThanOrEqual("LessThanOrEqual"),
  greaterThanOrEqual("GreaterThanOrEqual"),
  beginsWith("BeginsWith"),
  endsWith("EndsWith"),
  regEx("RegEx");

  static Operator fromValue(String value) => switch (value) {
    "Any" => .any,
    "IPMatch" => .iPMatch,
    "GeoMatch" => .geoMatch,
    "Equal" => .equal,
    "Contains" => .contains,
    "LessThan" => .lessThan,
    "GreaterThan" => .greaterThan,
    "LessThanOrEqual" => .lessThanOrEqual,
    "GreaterThanOrEqual" => .greaterThanOrEqual,
    "BeginsWith" => .beginsWith,
    "EndsWith" => .endsWith,
    "RegEx" => .regEx,
    _ => throw ArgumentError('Unknown Operator value: $value'),
  };
}
