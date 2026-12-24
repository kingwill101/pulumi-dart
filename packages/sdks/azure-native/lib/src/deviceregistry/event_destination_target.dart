import 'package:pulumi/pulumi.dart' as pulumi;

/// Target destination.
enum EventDestinationTarget(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  mqtt("Mqtt"),
  storage("Storage");

  static EventDestinationTarget fromValue(String value) => switch (value) {
    "Mqtt" => .mqtt,
    "Storage" => .storage,
    _ => throw ArgumentError('Unknown EventDestinationTarget value: $value'),
  };
}
