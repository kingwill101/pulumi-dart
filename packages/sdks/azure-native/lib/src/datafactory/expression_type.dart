import 'package:pulumi/pulumi.dart' as pulumi;

/// Expression type.
enum ExpressionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  expression("Expression");

  static ExpressionType fromValue(String value) => switch (value) {
    "Expression" => .expression,
    _ => throw ArgumentError('Unknown ExpressionType value: $value'),
  };
}
