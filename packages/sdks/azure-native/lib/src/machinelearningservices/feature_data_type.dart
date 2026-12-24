import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the data type
enum FeatureDataType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  string_("String"),
  integer("Integer"),
  long("Long"),
  float("Float"),
  double_("Double"),
  binary("Binary"),
  datetime("Datetime"),
  boolean("Boolean");

  static FeatureDataType fromValue(String value) => switch (value) {
    "String" => .string_,
    "Integer" => .integer,
    "Long" => .long,
    "Float" => .float,
    "Double" => .double_,
    "Binary" => .binary,
    "Datetime" => .datetime,
    "Boolean" => .boolean,
    _ => throw ArgumentError('Unknown FeatureDataType value: $value'),
  };
}
