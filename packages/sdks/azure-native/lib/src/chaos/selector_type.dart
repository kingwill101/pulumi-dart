import 'package:pulumi/pulumi.dart' as pulumi;

/// Enum of the selector type.
enum SelectorType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueList("List"),
  valueQuery("Query");

  static SelectorType fromValue(String value) => switch (value) {
    "List" => .valueList,
    "Query" => .valueQuery,
    _ => throw ArgumentError('Unknown SelectorType value: $value'),
  };
}
