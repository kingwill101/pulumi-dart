import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Type of the JMS Source. i.e. Queue or Topic
enum JMSType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  queue("QUEUE"),
  topic("TOPIC");

  static JMSType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "QUEUE" => .queue,
    "TOPIC" => .topic,
    _ => throw ArgumentError('Unknown JMSType value: $value'),
  };
}
