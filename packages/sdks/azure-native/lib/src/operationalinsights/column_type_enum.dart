import 'package:pulumi/pulumi.dart' as pulumi;

/// Column data type.
enum ColumnTypeEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  string_("string"),
  int_("int"),
  long("long"),
  real("real"),
  boolean("boolean"),
  dateTime("dateTime"),
  guid("guid"),
  dynamic_("dynamic");

  static ColumnTypeEnum fromValue(String value) => switch (value) {
    "string" => .string_,
    "int" => .int_,
    "long" => .long,
    "real" => .real,
    "boolean" => .boolean,
    "dateTime" => .dateTime,
    "guid" => .guid,
    "dynamic" => .dynamic_,
    _ => throw ArgumentError('Unknown ColumnTypeEnum value: $value'),
  };
}
