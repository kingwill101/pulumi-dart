import 'package:pulumi/pulumi.dart' as pulumi;

/// The data type of the compared operands (string, integer, floating point number or a boolean [true/false]]
enum PropertyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  string_("String"),
  integer("Integer"),
  number("Number"),
  boolean("Boolean");

  static PropertyType fromValue(String value) => switch (value) {
    "String" => .string_,
    "Integer" => .integer,
    "Number" => .number,
    "Boolean" => .boolean,
    _ => throw ArgumentError('Unknown PropertyType value: $value'),
  };
}
