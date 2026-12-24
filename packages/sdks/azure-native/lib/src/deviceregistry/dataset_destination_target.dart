import 'package:pulumi/pulumi.dart' as pulumi;

/// Target destination.
enum DatasetDestinationTarget(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  mqtt("Mqtt"),
  brokerStateStore("BrokerStateStore"),
  storage("Storage");

  static DatasetDestinationTarget fromValue(String value) => switch (value) {
    "Mqtt" => .mqtt,
    "BrokerStateStore" => .brokerStateStore,
    "Storage" => .storage,
    _ => throw ArgumentError('Unknown DatasetDestinationTarget value: $value'),
  };
}
