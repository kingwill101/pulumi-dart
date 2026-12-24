import 'package:pulumi/pulumi.dart' as pulumi;

/// When set to 'Keep', messages published to an MQTT broker will have the retain flag set. Default: 'Never'.
enum TopicRetainType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  keep("Keep"),
  never_("Never");

  static TopicRetainType fromValue(String value) => switch (value) {
    "Keep" => .keep,
    "Never" => .never_,
    _ => throw ArgumentError('Unknown TopicRetainType value: $value'),
  };
}
