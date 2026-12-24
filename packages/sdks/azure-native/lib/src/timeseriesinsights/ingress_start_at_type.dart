import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the ingressStartAt, It can be "EarliestAvailable", "EventSourceCreationTime", "CustomEnqueuedTime".
enum IngressStartAtType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEarliestAvailable("EarliestAvailable"),
  valueEventSourceCreationTime("EventSourceCreationTime"),
  valueCustomEnqueuedTime("CustomEnqueuedTime");

  static IngressStartAtType fromValue(String value) => switch (value) {
    "EarliestAvailable" => .valueEarliestAvailable,
    "EventSourceCreationTime" => .valueEventSourceCreationTime,
    "CustomEnqueuedTime" => .valueCustomEnqueuedTime,
    _ => throw ArgumentError('Unknown IngressStartAtType value: $value'),
  };
}
