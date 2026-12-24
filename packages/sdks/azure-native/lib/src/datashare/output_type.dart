import 'package:pulumi/pulumi.dart' as pulumi;

/// File output type
enum OutputType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCsv("Csv"),
  valueParquet("Parquet");

  static OutputType fromValue(String value) => switch (value) {
    "Csv" => .valueCsv,
    "Parquet" => .valueParquet,
    _ => throw ArgumentError('Unknown OutputType value: $value'),
  };
}
