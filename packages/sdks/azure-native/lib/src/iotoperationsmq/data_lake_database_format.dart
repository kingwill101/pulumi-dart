import 'package:pulumi/pulumi.dart' as pulumi;

/// DataLake database format to use.
enum DataLakeDatabaseFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  delta("delta"),
  parquet("parquet");

  static DataLakeDatabaseFormat fromValue(String value) => switch (value) {
    "delta" => .delta,
    "parquet" => .parquet,
    _ => throw ArgumentError('Unknown DataLakeDatabaseFormat value: $value'),
  };
}
