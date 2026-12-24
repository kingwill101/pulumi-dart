import 'package:pulumi/pulumi.dart' as pulumi;

/// The database engine type and version.
enum CloudSqlSettingsDatabaseVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sqlDatabaseVersionUnspecified("SQL_DATABASE_VERSION_UNSPECIFIED"),
  mysql56("MYSQL_5_6"),
  mysql57("MYSQL_5_7"),
  mysql80("MYSQL_8_0"),
  mysql8018("MYSQL_8_0_18"),
  mysql8026("MYSQL_8_0_26"),
  mysql8027("MYSQL_8_0_27"),
  mysql8028("MYSQL_8_0_28"),
  mysql8030("MYSQL_8_0_30"),
  mysql8031("MYSQL_8_0_31"),
  mysql8032("MYSQL_8_0_32"),
  mysql8033("MYSQL_8_0_33"),
  mysql8034("MYSQL_8_0_34"),
  postgres96("POSTGRES_9_6"),
  postgres11("POSTGRES_11"),
  postgres10("POSTGRES_10"),
  postgres12("POSTGRES_12"),
  postgres13("POSTGRES_13"),
  postgres14("POSTGRES_14"),
  postgres15("POSTGRES_15");

  static CloudSqlSettingsDatabaseVersion fromValue(String value) =>
      switch (value) {
        "SQL_DATABASE_VERSION_UNSPECIFIED" => .sqlDatabaseVersionUnspecified,
        "MYSQL_5_6" => .mysql56,
        "MYSQL_5_7" => .mysql57,
        "MYSQL_8_0" => .mysql80,
        "MYSQL_8_0_18" => .mysql8018,
        "MYSQL_8_0_26" => .mysql8026,
        "MYSQL_8_0_27" => .mysql8027,
        "MYSQL_8_0_28" => .mysql8028,
        "MYSQL_8_0_30" => .mysql8030,
        "MYSQL_8_0_31" => .mysql8031,
        "MYSQL_8_0_32" => .mysql8032,
        "MYSQL_8_0_33" => .mysql8033,
        "MYSQL_8_0_34" => .mysql8034,
        "POSTGRES_9_6" => .postgres96,
        "POSTGRES_11" => .postgres11,
        "POSTGRES_10" => .postgres10,
        "POSTGRES_12" => .postgres12,
        "POSTGRES_13" => .postgres13,
        "POSTGRES_14" => .postgres14,
        "POSTGRES_15" => .postgres15,
        _ => throw ArgumentError(
          'Unknown CloudSqlSettingsDatabaseVersion value: $value',
        ),
      };
}
