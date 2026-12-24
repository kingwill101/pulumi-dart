import 'package:pulumi/pulumi.dart' as pulumi;

/// The file type of flow log.
enum FlowLogFormatType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueJSON("JSON");

  static FlowLogFormatType fromValue(String value) => switch (value) {
    "JSON" => .valueJSON,
    _ => throw ArgumentError('Unknown FlowLogFormatType value: $value'),
  };
}
