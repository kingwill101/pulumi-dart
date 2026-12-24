import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the policy to apply to events that arrive at the output and cannot be written to the external storage due to being malformed (missing column values, column values of wrong type or size).
enum OutputErrorPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStop("Stop"),
  valueDrop("Drop");

  static OutputErrorPolicy fromValue(String value) => switch (value) {
    "Stop" => .valueStop,
    "Drop" => .valueDrop,
    _ => throw ArgumentError('Unknown OutputErrorPolicy value: $value'),
  };
}
