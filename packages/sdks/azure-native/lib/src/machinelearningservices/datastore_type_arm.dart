import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies datastore type.
enum DatastoreTypeArm(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBlob("blob"),
  valueAdls("adls"),
  valueAdlsGen2("adls-gen2"),
  valueDbfs("dbfs"),
  valueFile("file"),
  valueMysqldb("mysqldb"),
  valueSqldb("sqldb"),
  valuePsqldb("psqldb");

  static DatastoreTypeArm fromValue(String value) => switch (value) {
    "blob" => .valueBlob,
    "adls" => .valueAdls,
    "adls-gen2" => .valueAdlsGen2,
    "dbfs" => .valueDbfs,
    "file" => .valueFile,
    "mysqldb" => .valueMysqldb,
    "sqldb" => .valueSqldb,
    "psqldb" => .valuePsqldb,
    _ => throw ArgumentError('Unknown DatastoreTypeArm value: $value'),
  };
}
