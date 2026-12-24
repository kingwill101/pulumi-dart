import 'package:pulumi/pulumi.dart' as pulumi;

/// Capability of the Ground Station.
enum Capability(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEarthObservation("EarthObservation"),
  valueCommunication("Communication");

  static Capability fromValue(String value) => switch (value) {
    "EarthObservation" => .valueEarthObservation,
    "Communication" => .valueCommunication,
    _ => throw ArgumentError('Unknown Capability value: $value'),
  };
}
