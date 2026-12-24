import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The database engine major version. This is an optional field and it is populated at the Cluster creation time. If a database version is not supplied at cluster creation time, then a default database version will be used.
enum ClusterDatabaseVersionAlloydbV1alpha(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  databaseVersionUnspecified("DATABASE_VERSION_UNSPECIFIED"),
  postgres13("POSTGRES_13"),
  postgres14("POSTGRES_14"),
  postgres15("POSTGRES_15");

  static ClusterDatabaseVersionAlloydbV1alpha fromValue(String value) =>
      switch (value) {
        "DATABASE_VERSION_UNSPECIFIED" => .databaseVersionUnspecified,
        "POSTGRES_13" => .postgres13,
        "POSTGRES_14" => .postgres14,
        "POSTGRES_15" => .postgres15,
        _ => throw ArgumentError(
          'Unknown ClusterDatabaseVersionAlloydbV1alpha value: $value',
        ),
      };
}
