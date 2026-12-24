import 'package:pulumi/pulumi.dart' as pulumi;

/// The high availability type.
enum SAPHighAvailabilityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  availabilitySet("AvailabilitySet"),
  availabilityZone("AvailabilityZone");

  static SAPHighAvailabilityType fromValue(String value) => switch (value) {
    "AvailabilitySet" => .availabilitySet,
    "AvailabilityZone" => .availabilityZone,
    _ => throw ArgumentError('Unknown SAPHighAvailabilityType value: $value'),
  };
}
