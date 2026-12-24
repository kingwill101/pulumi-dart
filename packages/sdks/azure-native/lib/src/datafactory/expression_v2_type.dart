import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of expressions supported by the system. Type: string.
enum ExpressionV2Type(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  constant("Constant"),
  field("Field"),
  unary("Unary"),
  binary("Binary"),
  nAry("NAry");

  static ExpressionV2Type fromValue(String value) => switch (value) {
    "Constant" => .constant,
    "Field" => .field,
    "Unary" => .unary,
    "Binary" => .binary,
    "NAry" => .nAry,
    _ => throw ArgumentError('Unknown ExpressionV2Type value: $value'),
  };
}
