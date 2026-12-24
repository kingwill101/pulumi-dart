import 'package:pulumi/pulumi.dart' as pulumi;

/// Operator used for list of dependencies in criteria array.
enum Operator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAND("AND"),
  valueOR("OR");

  static Operator fromValue(String value) => switch (value) {
    "AND" => .valueAND,
    "OR" => .valueOR,
    _ => throw ArgumentError('Unknown Operator value: $value'),
  };
}
