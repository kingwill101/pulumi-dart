import 'package:pulumi/pulumi.dart' as pulumi;

/// Enum indicating the type of the Analytics item.
enum ItemType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("none"),
  query("query"),
  recent("recent"),
  function("function");

  static ItemType fromValue(String value) => switch (value) {
    "none" => .none,
    "query" => .query,
    "recent" => .recent,
    "function" => .function,
    _ => throw ArgumentError('Unknown ItemType value: $value'),
  };
}
