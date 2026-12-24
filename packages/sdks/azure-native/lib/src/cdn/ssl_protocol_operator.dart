import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes operator to be matched
enum SslProtocolOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  equal("Equal");

  static SslProtocolOperator fromValue(String value) => switch (value) {
    "Equal" => .equal,
    _ => throw ArgumentError('Unknown SslProtocolOperator value: $value'),
  };
}
