import 'package:pulumi/pulumi.dart' as pulumi;

/// Match condition to apply RouteMap rules.
enum RouteMapMatchCondition(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueContains("Contains"),
  valueEquals("Equals"),
  valueNotContains("NotContains"),
  valueNotEquals("NotEquals");

  static RouteMapMatchCondition fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "Contains" => .valueContains,
    "Equals" => .valueEquals,
    "NotContains" => .valueNotContains,
    "NotEquals" => .valueNotEquals,
    _ => throw ArgumentError('Unknown RouteMapMatchCondition value: $value'),
  };
}
