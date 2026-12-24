import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes operator to be matched
enum RequestMethodOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  equal("Equal");

  static RequestMethodOperator fromValue(String value) => switch (value) {
    "Equal" => .equal,
    _ => throw ArgumentError('Unknown RequestMethodOperator value: $value'),
  };
}
