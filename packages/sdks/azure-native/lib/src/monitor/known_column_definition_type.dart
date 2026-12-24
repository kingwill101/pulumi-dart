import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the column data.
enum KnownColumnDefinitionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueString("string"),
  valueInt("int"),
  valueLong("long"),
  valueReal("real"),
  valueBoolean("boolean"),
  valueDatetime("datetime"),
  valueDynamic("dynamic");

  static KnownColumnDefinitionType fromValue(String value) => switch (value) {
    "string" => .valueString,
    "int" => .valueInt,
    "long" => .valueLong,
    "real" => .valueReal,
    "boolean" => .valueBoolean,
    "datetime" => .valueDatetime,
    "dynamic" => .valueDynamic,
    _ => throw ArgumentError('Unknown KnownColumnDefinitionType value: $value'),
  };
}
