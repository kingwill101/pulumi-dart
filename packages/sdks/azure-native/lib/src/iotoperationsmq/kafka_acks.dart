import 'package:pulumi/pulumi.dart' as pulumi;

/// The kafka acks to use.
enum KafkaAcks(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  zero("zero"),
  one("one"),
  all("all");

  static KafkaAcks fromValue(String value) => switch (value) {
    "zero" => .zero,
    "one" => .one,
    "all" => .all,
    _ => throw ArgumentError('Unknown KafkaAcks value: $value'),
  };
}
