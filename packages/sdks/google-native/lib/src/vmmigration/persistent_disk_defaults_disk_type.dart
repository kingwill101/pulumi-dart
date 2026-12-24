import 'package:pulumi/pulumi.dart' as pulumi;

/// The disk type to use.
enum PersistentDiskDefaultsDiskType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  computeEngineDiskTypeUnspecified("COMPUTE_ENGINE_DISK_TYPE_UNSPECIFIED"),
  computeEngineDiskTypeStandard("COMPUTE_ENGINE_DISK_TYPE_STANDARD"),
  computeEngineDiskTypeSsd("COMPUTE_ENGINE_DISK_TYPE_SSD"),
  computeEngineDiskTypeBalanced("COMPUTE_ENGINE_DISK_TYPE_BALANCED");

  static PersistentDiskDefaultsDiskType fromValue(String value) =>
      switch (value) {
        "COMPUTE_ENGINE_DISK_TYPE_UNSPECIFIED" =>
          .computeEngineDiskTypeUnspecified,
        "COMPUTE_ENGINE_DISK_TYPE_STANDARD" => .computeEngineDiskTypeStandard,
        "COMPUTE_ENGINE_DISK_TYPE_SSD" => .computeEngineDiskTypeSsd,
        "COMPUTE_ENGINE_DISK_TYPE_BALANCED" => .computeEngineDiskTypeBalanced,
        _ => throw ArgumentError(
          'Unknown PersistentDiskDefaultsDiskType value: $value',
        ),
      };
}
