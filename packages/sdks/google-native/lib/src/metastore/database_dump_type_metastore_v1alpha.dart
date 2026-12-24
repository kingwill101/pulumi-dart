import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The type of the database dump. If unspecified, defaults to MYSQL.
enum DatabaseDumpTypeMetastoreV1alpha(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  mysql("MYSQL"),
  avro("AVRO");

  static DatabaseDumpTypeMetastoreV1alpha fromValue(String value) =>
      switch (value) {
        "TYPE_UNSPECIFIED" => .typeUnspecified,
        "MYSQL" => .mysql,
        "AVRO" => .avro,
        _ => throw ArgumentError(
          'Unknown DatabaseDumpTypeMetastoreV1alpha value: $value',
        ),
      };
}
