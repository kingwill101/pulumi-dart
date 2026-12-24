import 'package:pulumi/pulumi.dart' as pulumi;

/// Allocation policy to be used by this provisioning service.
enum AllocationPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHashed("Hashed"),
  valueGeoLatency("GeoLatency"),
  valueStatic("Static");

  static AllocationPolicy fromValue(String value) => switch (value) {
    "Hashed" => .valueHashed,
    "GeoLatency" => .valueGeoLatency,
    "Static" => .valueStatic,
    _ => throw ArgumentError('Unknown AllocationPolicy value: $value'),
  };
}
