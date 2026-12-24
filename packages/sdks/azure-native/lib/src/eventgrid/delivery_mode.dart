import 'package:pulumi/pulumi.dart' as pulumi;

/// Delivery mode of the event subscription.
enum DeliveryMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueQueue("Queue"),
  valuePush("Push");

  static DeliveryMode fromValue(String value) => switch (value) {
    "Queue" => .valueQueue,
    "Push" => .valuePush,
    _ => throw ArgumentError('Unknown DeliveryMode value: $value'),
  };
}
