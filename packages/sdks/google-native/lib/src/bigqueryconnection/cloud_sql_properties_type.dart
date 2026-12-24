import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the Cloud SQL database.
enum CloudSqlPropertiesType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  databaseTypeUnspecified("DATABASE_TYPE_UNSPECIFIED"),
  postgres("POSTGRES"),
  mysql("MYSQL");

  static CloudSqlPropertiesType fromValue(String value) => switch (value) {
    "DATABASE_TYPE_UNSPECIFIED" => .databaseTypeUnspecified,
    "POSTGRES" => .postgres,
    "MYSQL" => .mysql,
    _ => throw ArgumentError('Unknown CloudSqlPropertiesType value: $value'),
  };
}
