import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The type of data this data collector will collect.
enum DataCollectorType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  integer("INTEGER"),
  float("FLOAT"),
  string_("STRING"),
  boolean("BOOLEAN"),
  datetime("DATETIME");

  static DataCollectorType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "INTEGER" => .integer,
    "FLOAT" => .float,
    "STRING" => .string_,
    "BOOLEAN" => .boolean,
    "DATETIME" => .datetime,
    _ => throw ArgumentError('Unknown DataCollectorType value: $value'),
  };
}
