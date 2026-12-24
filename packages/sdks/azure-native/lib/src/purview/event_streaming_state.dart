import 'package:pulumi/pulumi.dart' as pulumi;

/// The state of the event streaming service
enum EventStreamingState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled");

  static EventStreamingState fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    _ => throw ArgumentError('Unknown EventStreamingState value: $value'),
  };
}
