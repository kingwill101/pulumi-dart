import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The database engine major version. This is an optional field. If a database version is not supplied at cluster creation time, then a default database version will be used.
enum AlloyDbSettingsDatabaseVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  databaseVersionUnspecified("DATABASE_VERSION_UNSPECIFIED"),
  postgres14("POSTGRES_14"),
  postgres15("POSTGRES_15");

  static AlloyDbSettingsDatabaseVersion fromValue(String value) =>
      switch (value) {
        "DATABASE_VERSION_UNSPECIFIED" => .databaseVersionUnspecified,
        "POSTGRES_14" => .postgres14,
        "POSTGRES_15" => .postgres15,
        _ => throw ArgumentError(
          'Unknown AlloyDbSettingsDatabaseVersion value: $value',
        ),
      };
}
