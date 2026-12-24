import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The top level type of this field. Can be any GoogleSQL data type (e.g., "INT64", "DATE", "ARRAY").
enum StandardSqlDataTypeTypeKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeKindUnspecified("TYPE_KIND_UNSPECIFIED"),
  int64("INT64"),
  bool_("BOOL"),
  float64("FLOAT64"),
  string_("STRING"),
  bytes("BYTES"),
  timestamp("TIMESTAMP"),
  date("DATE"),
  time("TIME"),
  datetime("DATETIME"),
  interval("INTERVAL"),
  geography("GEOGRAPHY"),
  numeric("NUMERIC"),
  bignumeric("BIGNUMERIC"),
  json("JSON"),
  array("ARRAY"),
  struct("STRUCT"),
  range("RANGE");

  static StandardSqlDataTypeTypeKind fromValue(String value) => switch (value) {
    "TYPE_KIND_UNSPECIFIED" => .typeKindUnspecified,
    "INT64" => .int64,
    "BOOL" => .bool_,
    "FLOAT64" => .float64,
    "STRING" => .string_,
    "BYTES" => .bytes,
    "TIMESTAMP" => .timestamp,
    "DATE" => .date,
    "TIME" => .time,
    "DATETIME" => .datetime,
    "INTERVAL" => .interval,
    "GEOGRAPHY" => .geography,
    "NUMERIC" => .numeric,
    "BIGNUMERIC" => .bignumeric,
    "JSON" => .json,
    "ARRAY" => .array,
    "STRUCT" => .struct,
    "RANGE" => .range,
    _ => throw ArgumentError(
      'Unknown StandardSqlDataTypeTypeKind value: $value',
    ),
  };
}
