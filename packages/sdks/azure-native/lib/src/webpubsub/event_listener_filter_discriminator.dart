import 'package:pulumi/pulumi.dart' as pulumi;

enum EventListenerFilterDiscriminator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEventName("EventName");

  static EventListenerFilterDiscriminator fromValue(String value) =>
      switch (value) {
        "EventName" => .valueEventName,
        _ => throw ArgumentError(
          'Unknown EventListenerFilterDiscriminator value: $value',
        ),
      };
}
