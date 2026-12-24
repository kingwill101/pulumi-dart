import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The type of the database dump. If unspecified, defaults to MYSQL.
enum DatabaseDumpType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  mysql("MYSQL"),
  avro("AVRO");

  static DatabaseDumpType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "MYSQL" => .mysql,
    "AVRO" => .avro,
    _ => throw ArgumentError('Unknown DatabaseDumpType value: $value'),
  };
}
