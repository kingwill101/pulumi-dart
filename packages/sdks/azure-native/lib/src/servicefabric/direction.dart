import 'package:pulumi/pulumi.dart' as pulumi;

/// Network security rule direction.
enum Direction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInbound("inbound"),
  valueOutbound("outbound");

  static Direction fromValue(String value) => switch (value) {
    "inbound" => .valueInbound,
    "outbound" => .valueOutbound,
    _ => throw ArgumentError('Unknown Direction value: $value'),
  };
}
