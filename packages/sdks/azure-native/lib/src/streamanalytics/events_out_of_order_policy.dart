import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the policy to apply to events that arrive out of order in the input event stream.
enum EventsOutOfOrderPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAdjust("Adjust"),
  valueDrop("Drop");

  static EventsOutOfOrderPolicy fromValue(String value) => switch (value) {
    "Adjust" => .valueAdjust,
    "Drop" => .valueDrop,
    _ => throw ArgumentError('Unknown EventsOutOfOrderPolicy value: $value'),
  };
}
