import 'package:pulumi/pulumi.dart' as pulumi;

/// The database provider.
enum DatabaseTypeProvider(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  databaseProviderUnspecified("DATABASE_PROVIDER_UNSPECIFIED"),
  cloudsql("CLOUDSQL"),
  rds("RDS"),
  aurora("AURORA"),
  alloydb("ALLOYDB");

  static DatabaseTypeProvider fromValue(String value) => switch (value) {
    "DATABASE_PROVIDER_UNSPECIFIED" => .databaseProviderUnspecified,
    "CLOUDSQL" => .cloudsql,
    "RDS" => .rds,
    "AURORA" => .aurora,
    "ALLOYDB" => .alloydb,
    _ => throw ArgumentError('Unknown DatabaseTypeProvider value: $value'),
  };
}
