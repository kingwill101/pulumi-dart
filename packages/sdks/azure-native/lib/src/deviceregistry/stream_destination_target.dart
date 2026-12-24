import 'package:pulumi/pulumi.dart' as pulumi;

/// Target destination.
enum StreamDestinationTarget(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  mqtt("Mqtt"),
  storage("Storage");

  static StreamDestinationTarget fromValue(String value) => switch (value) {
    "Mqtt" => .mqtt,
    "Storage" => .storage,
    _ => throw ArgumentError('Unknown StreamDestinationTarget value: $value'),
  };
}
