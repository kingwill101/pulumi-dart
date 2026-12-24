import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the parameter.
enum ScriptActivityParameterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  boolean("Boolean"),
  dateTime("DateTime"),
  dateTimeOffset("DateTimeOffset"),
  decimal("Decimal"),
  double_("Double"),
  guid("Guid"),
  int16("Int16"),
  int32("Int32"),
  int64("Int64"),
  single("Single"),
  string_("String"),
  timespan("Timespan");

  static ScriptActivityParameterType fromValue(String value) => switch (value) {
    "Boolean" => .boolean,
    "DateTime" => .dateTime,
    "DateTimeOffset" => .dateTimeOffset,
    "Decimal" => .decimal,
    "Double" => .double_,
    "Guid" => .guid,
    "Int16" => .int16,
    "Int32" => .int32,
    "Int64" => .int64,
    "Single" => .single,
    "String" => .string_,
    "Timespan" => .timespan,
    _ => throw ArgumentError(
      'Unknown ScriptActivityParameterType value: $value',
    ),
  };
}
