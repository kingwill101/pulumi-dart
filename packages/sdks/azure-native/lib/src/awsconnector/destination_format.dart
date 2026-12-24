import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the file format used when exporting data to Amazon S3.  *Allowed values*: ``CSV`` | ``ORC`` | ``Parquet``
enum DestinationFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cSV("CSV"),
  oRC("ORC"),
  parquet("Parquet");

  static DestinationFormat fromValue(String value) => switch (value) {
    "CSV" => .cSV,
    "ORC" => .oRC,
    "Parquet" => .parquet,
    _ => throw ArgumentError('Unknown DestinationFormat value: $value'),
  };
}
