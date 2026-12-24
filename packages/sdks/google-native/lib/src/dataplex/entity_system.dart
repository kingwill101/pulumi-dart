import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Immutable. Identifies the storage system of the entity data.
enum EntitySystem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  storageSystemUnspecified("STORAGE_SYSTEM_UNSPECIFIED"),
  cloudStorage("CLOUD_STORAGE"),
  bigquery("BIGQUERY");

  static EntitySystem fromValue(String value) => switch (value) {
    "STORAGE_SYSTEM_UNSPECIFIED" => .storageSystemUnspecified,
    "CLOUD_STORAGE" => .cloudStorage,
    "BIGQUERY" => .bigquery,
    _ => throw ArgumentError('Unknown EntitySystem value: $value'),
  };
}
