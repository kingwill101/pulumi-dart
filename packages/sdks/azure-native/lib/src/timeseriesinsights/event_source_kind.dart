import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind of the event source.
enum EventSourceKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMicrosoftEventHub("Microsoft.EventHub"),
  valueMicrosoftIoTHub("Microsoft.IoTHub");

  static EventSourceKind fromValue(String value) => switch (value) {
    "Microsoft.EventHub" => .valueMicrosoftEventHub,
    "Microsoft.IoTHub" => .valueMicrosoftIoTHub,
    _ => throw ArgumentError('Unknown EventSourceKind value: $value'),
  };
}
