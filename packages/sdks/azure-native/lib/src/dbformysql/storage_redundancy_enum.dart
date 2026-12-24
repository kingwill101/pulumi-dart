import 'package:pulumi/pulumi.dart' as pulumi;

/// The redundant type of the server storage. The parameter is used for server creation.
enum StorageRedundancyEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLocalRedundancy("LocalRedundancy"),
  valueZoneRedundancy("ZoneRedundancy");

  static StorageRedundancyEnum fromValue(String value) => switch (value) {
    "LocalRedundancy" => .valueLocalRedundancy,
    "ZoneRedundancy" => .valueZoneRedundancy,
    _ => throw ArgumentError('Unknown StorageRedundancyEnum value: $value'),
  };
}
