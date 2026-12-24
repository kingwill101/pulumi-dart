import 'package:pulumi/pulumi.dart' as pulumi;

/// The event delivery schema for the event subscription.
enum EventDeliverySchema(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEventGridSchema("EventGridSchema"),
  valueCustomInputSchema("CustomInputSchema"),
  valueCloudEventSchemaV10("CloudEventSchemaV1_0");

  static EventDeliverySchema fromValue(String value) => switch (value) {
    "EventGridSchema" => .valueEventGridSchema,
    "CustomInputSchema" => .valueCustomInputSchema,
    "CloudEventSchemaV1_0" => .valueCloudEventSchemaV10,
    _ => throw ArgumentError('Unknown EventDeliverySchema value: $value'),
  };
}
