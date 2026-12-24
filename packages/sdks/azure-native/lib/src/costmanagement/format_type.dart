import 'package:pulumi/pulumi.dart' as pulumi;

/// The format of the report being delivered.
enum FormatType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCsv("Csv");

  static FormatType fromValue(String value) => switch (value) {
    "Csv" => .valueCsv,
    _ => throw ArgumentError('Unknown FormatType value: $value'),
  };
}
