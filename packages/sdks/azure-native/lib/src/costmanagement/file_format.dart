import 'package:pulumi/pulumi.dart' as pulumi;

/// Destination of the view data. Currently only CSV format is supported.
enum FileFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCsv("Csv");

  static FileFormat fromValue(String value) => switch (value) {
    "Csv" => .valueCsv,
    _ => throw ArgumentError('Unknown FileFormat value: $value'),
  };
}
