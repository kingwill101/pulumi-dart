import 'package:pulumi/pulumi.dart' as pulumi;

/// The table type.
enum TableType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  hive("HIVE");

  static TableType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "HIVE" => .hive,
    _ => throw ArgumentError('Unknown TableType value: $value'),
  };
}
