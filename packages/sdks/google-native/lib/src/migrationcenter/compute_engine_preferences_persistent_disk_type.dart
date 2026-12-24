import 'package:pulumi/pulumi.dart' as pulumi;

/// Persistent disk type to use. If unspecified (default), all types are considered, based on available usage data.
enum ComputeEnginePreferencesPersistentDiskType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  persistentDiskTypeUnspecified("PERSISTENT_DISK_TYPE_UNSPECIFIED"),
  persistentDiskTypeStandard("PERSISTENT_DISK_TYPE_STANDARD"),
  persistentDiskTypeBalanced("PERSISTENT_DISK_TYPE_BALANCED"),
  persistentDiskTypeSsd("PERSISTENT_DISK_TYPE_SSD");

  static ComputeEnginePreferencesPersistentDiskType fromValue(String value) =>
      switch (value) {
        "PERSISTENT_DISK_TYPE_UNSPECIFIED" => .persistentDiskTypeUnspecified,
        "PERSISTENT_DISK_TYPE_STANDARD" => .persistentDiskTypeStandard,
        "PERSISTENT_DISK_TYPE_BALANCED" => .persistentDiskTypeBalanced,
        "PERSISTENT_DISK_TYPE_SSD" => .persistentDiskTypeSsd,
        _ => throw ArgumentError(
          'Unknown ComputeEnginePreferencesPersistentDiskType value: $value',
        ),
      };
}
