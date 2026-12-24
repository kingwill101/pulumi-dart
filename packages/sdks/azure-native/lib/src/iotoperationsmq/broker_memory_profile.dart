import 'package:pulumi/pulumi.dart' as pulumi;

/// Memory profile of broker.
enum BrokerMemoryProfile(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  tiny("tiny"),
  low("low"),
  medium("medium"),
  high("high");

  static BrokerMemoryProfile fromValue(String value) => switch (value) {
    "tiny" => .tiny,
    "low" => .low,
    "medium" => .medium,
    "high" => .high,
    _ => throw ArgumentError('Unknown BrokerMemoryProfile value: $value'),
  };
}
