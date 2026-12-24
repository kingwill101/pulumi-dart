import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes operator to be matched
enum IsDeviceOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  equal("Equal");

  static IsDeviceOperator fromValue(String value) => switch (value) {
    "Equal" => .equal,
    _ => throw ArgumentError('Unknown IsDeviceOperator value: $value'),
  };
}
