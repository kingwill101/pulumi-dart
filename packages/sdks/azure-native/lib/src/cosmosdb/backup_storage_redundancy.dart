import 'package:pulumi/pulumi.dart' as pulumi;

/// Enum to indicate type of backup residency
enum BackupStorageRedundancy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGeo("Geo"),
  valueLocal("Local"),
  valueZone("Zone");

  static BackupStorageRedundancy fromValue(String value) => switch (value) {
    "Geo" => .valueGeo,
    "Local" => .valueLocal,
    "Zone" => .valueZone,
    _ => throw ArgumentError('Unknown BackupStorageRedundancy value: $value'),
  };
}
