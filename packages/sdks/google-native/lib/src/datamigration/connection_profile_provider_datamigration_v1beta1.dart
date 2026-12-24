import 'package:pulumi/pulumi.dart' as pulumi;

/// The database provider.
enum ConnectionProfileProviderDatamigrationV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  databaseProviderUnspecified("DATABASE_PROVIDER_UNSPECIFIED"),
  cloudsql("CLOUDSQL"),
  rds("RDS");

  static ConnectionProfileProviderDatamigrationV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "DATABASE_PROVIDER_UNSPECIFIED" => .databaseProviderUnspecified,
    "CLOUDSQL" => .cloudsql,
    "RDS" => .rds,
    _ => throw ArgumentError(
      'Unknown ConnectionProfileProviderDatamigrationV1beta1 value: $value',
    ),
  };
}
