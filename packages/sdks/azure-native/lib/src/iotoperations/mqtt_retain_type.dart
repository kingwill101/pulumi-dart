import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether or not to keep the retain setting.
enum MqttRetainType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  keep("Keep"),
  never_("Never");

  static MqttRetainType fromValue(String value) => switch (value) {
    "Keep" => .keep,
    "Never" => .never_,
    _ => throw ArgumentError('Unknown MqttRetainType value: $value'),
  };
}
