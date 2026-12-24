import 'package:pulumi/pulumi.dart' as pulumi;

/// Memory profile of Broker.
enum BrokerMemoryProfile(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  tiny("Tiny"),
  low("Low"),
  medium("Medium"),
  high("High");

  static BrokerMemoryProfile fromValue(String value) => switch (value) {
    "Tiny" => .tiny,
    "Low" => .low,
    "Medium" => .medium,
    "High" => .high,
    _ => throw ArgumentError('Unknown BrokerMemoryProfile value: $value'),
  };
}
