import 'package:pulumi/pulumi.dart' as pulumi;

/// This determines the format that is expected for incoming events published to the topic.
enum EventInputSchema(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCloudEventSchemaV10("CloudEventSchemaV1_0");

  static EventInputSchema fromValue(String value) => switch (value) {
    "CloudEventSchemaV1_0" => .valueCloudEventSchemaV10,
    _ => throw ArgumentError('Unknown EventInputSchema value: $value'),
  };
}
