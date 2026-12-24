import 'package:pulumi/pulumi.dart' as pulumi;

/// This is a required field, it specifies the format for the inventory files.
enum Format(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCsv("Csv"),
  valueParquet("Parquet");

  static Format fromValue(String value) => switch (value) {
    "Csv" => .valueCsv,
    "Parquet" => .valueParquet,
    _ => throw ArgumentError('Unknown Format value: $value'),
  };
}
