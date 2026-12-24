import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The type of a queue (push or pull). `Queue.type` is an immutable property of the queue that is set at the queue creation time. When left unspecified, the default value of `PUSH` is selected.
enum QueueType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  pull("PULL"),
  push("PUSH");

  static QueueType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "PULL" => .pull,
    "PUSH" => .push,
    _ => throw ArgumentError('Unknown QueueType value: $value'),
  };
}
