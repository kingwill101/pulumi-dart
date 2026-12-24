import 'package:pulumi/pulumi.dart' as pulumi;

/// The event delivery schema for the event subscription.
enum DeliverySchema(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCloudEventSchemaV10("CloudEventSchemaV1_0");

  static DeliverySchema fromValue(String value) => switch (value) {
    "CloudEventSchemaV1_0" => .valueCloudEventSchemaV10,
    _ => throw ArgumentError('Unknown DeliverySchema value: $value'),
  };
}
