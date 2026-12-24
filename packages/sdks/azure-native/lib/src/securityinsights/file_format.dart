import 'package:pulumi/pulumi.dart' as pulumi;

/// The format of the file
enum FileFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCSV("CSV"),
  valueJSON("JSON"),
  valueUnspecified("Unspecified");

  static FileFormat fromValue(String value) => switch (value) {
    "CSV" => .valueCSV,
    "JSON" => .valueJSON,
    "Unspecified" => .valueUnspecified,
    _ => throw ArgumentError('Unknown FileFormat value: $value'),
  };
}
