import 'package:pulumi/pulumi.dart' as pulumi;

/// The database type.
enum DatabaseType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  hive("HIVE");

  static DatabaseType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "HIVE" => .hive,
    _ => throw ArgumentError('Unknown DatabaseType value: $value'),
  };
}
