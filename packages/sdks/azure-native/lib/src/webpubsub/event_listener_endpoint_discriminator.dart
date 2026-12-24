import 'package:pulumi/pulumi.dart' as pulumi;

enum EventListenerEndpointDiscriminator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEventHub("EventHub");

  static EventListenerEndpointDiscriminator fromValue(String value) =>
      switch (value) {
        "EventHub" => .valueEventHub,
        _ => throw ArgumentError(
          'Unknown EventListenerEndpointDiscriminator value: $value',
        ),
      };
}
