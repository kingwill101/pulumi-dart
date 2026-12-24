import 'package:pulumi/pulumi.dart' as pulumi;

enum PolicyGroupTagOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  equals("equals"),
  notEquals("notEquals"),
  exists("exists"),
  notExists("notExists");

  static PolicyGroupTagOperator fromValue(String value) => switch (value) {
    "equals" => .equals,
    "notEquals" => .notEquals,
    "exists" => .exists,
    "notExists" => .notExists,
    _ => throw ArgumentError('Unknown PolicyGroupTagOperator value: $value'),
  };
}
