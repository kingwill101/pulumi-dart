import 'package:pulumi/pulumi.dart' as pulumi;

/// The data format of the message. Optionally the data format can be added to each message.
enum DataFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMULTIJSON("MULTIJSON"),
  valueJSON("JSON"),
  valueCSV("CSV");

  static DataFormat fromValue(String value) => switch (value) {
    "MULTIJSON" => .valueMULTIJSON,
    "JSON" => .valueJSON,
    "CSV" => .valueCSV,
    _ => throw ArgumentError('Unknown DataFormat value: $value'),
  };
}
