import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes operator to be matched
enum UrlFileExtensionOperator(@override final String wireValue)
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
  regEx("RegEx");

  static UrlFileExtensionOperator fromValue(String value) => switch (value) {
    "Any" => .any,
    "Equal" => .equal,
    "Contains" => .contains,
    "BeginsWith" => .beginsWith,
    "EndsWith" => .endsWith,
    "LessThan" => .lessThan,
    "LessThanOrEqual" => .lessThanOrEqual,
    "GreaterThan" => .greaterThan,
    "GreaterThanOrEqual" => .greaterThanOrEqual,
    "RegEx" => .regEx,
    _ => throw ArgumentError('Unknown UrlFileExtensionOperator value: $value'),
  };
}
