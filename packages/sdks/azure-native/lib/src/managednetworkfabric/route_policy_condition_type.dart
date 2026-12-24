import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the condition used.
enum RoutePolicyConditionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueOr("Or"),
  valueAnd("And");

  static RoutePolicyConditionType fromValue(String value) => switch (value) {
    "Or" => .valueOr,
    "And" => .valueAnd,
    _ => throw ArgumentError('Unknown RoutePolicyConditionType value: $value'),
  };
}
