import 'package:pulumi/pulumi.dart' as pulumi;

enum TagOperator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  equals("equals"),
  notEquals("notEquals"),
  exists("exists"),
  notExists("notExists");

  static TagOperator fromValue(String value) => switch (value) {
    "equals" => .equals,
    "notEquals" => .notEquals,
    "exists" => .exists,
    "notExists" => .notExists,
    _ => throw ArgumentError('Unknown TagOperator value: $value'),
  };
}
