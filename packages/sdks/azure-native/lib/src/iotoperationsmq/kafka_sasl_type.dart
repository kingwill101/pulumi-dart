import 'package:pulumi/pulumi.dart' as pulumi;

/// Sasl Mechanism for remote broker authentication.
enum KafkaSaslType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  plain("plain"),
  scramSha256("scramSha256"),
  scramSha512("scramSha512");

  static KafkaSaslType fromValue(String value) => switch (value) {
    "plain" => .plain,
    "scramSha256" => .scramSha256,
    "scramSha512" => .scramSha512,
    _ => throw ArgumentError('Unknown KafkaSaslType value: $value'),
  };
}
