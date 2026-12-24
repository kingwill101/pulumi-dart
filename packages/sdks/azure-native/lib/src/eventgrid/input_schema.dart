import 'package:pulumi/pulumi.dart' as pulumi;

/// This determines the format that Event Grid should expect for incoming events published to the topic.
enum InputSchema(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEventGridSchema("EventGridSchema"),
  valueCustomEventSchema("CustomEventSchema"),
  valueCloudEventSchemaV10("CloudEventSchemaV1_0");

  static InputSchema fromValue(String value) => switch (value) {
    "EventGridSchema" => .valueEventGridSchema,
    "CustomEventSchema" => .valueCustomEventSchema,
    "CloudEventSchemaV1_0" => .valueCloudEventSchemaV10,
    _ => throw ArgumentError('Unknown InputSchema value: $value'),
  };
}
