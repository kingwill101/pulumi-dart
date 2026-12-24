import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of Digital Twins endpoint
enum EndpointType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEventHub("EventHub"),
  valueEventGrid("EventGrid"),
  valueServiceBus("ServiceBus");

  static EndpointType fromValue(String value) => switch (value) {
    "EventHub" => .valueEventHub,
    "EventGrid" => .valueEventGrid,
    "ServiceBus" => .valueServiceBus,
    _ => throw ArgumentError('Unknown EndpointType value: $value'),
  };
}
