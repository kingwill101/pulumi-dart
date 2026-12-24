import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes operator to be matched
enum HttpVersionOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  equal("Equal");

  static HttpVersionOperator fromValue(String value) => switch (value) {
    "Equal" => .equal,
    _ => throw ArgumentError('Unknown HttpVersionOperator value: $value'),
  };
}
