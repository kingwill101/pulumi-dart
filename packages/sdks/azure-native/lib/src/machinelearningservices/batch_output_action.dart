import 'package:pulumi/pulumi.dart' as pulumi;

/// Enum to determine how batch inferencing will handle output
enum BatchOutputAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  summaryOnly("SummaryOnly"),
  appendRow("AppendRow");

  static BatchOutputAction fromValue(String value) => switch (value) {
    "SummaryOnly" => .summaryOnly,
    "AppendRow" => .appendRow,
    _ => throw ArgumentError('Unknown BatchOutputAction value: $value'),
  };
}
