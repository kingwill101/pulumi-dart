import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The type of disk provisioning to use for the VM.
enum BootDiskDefaultsDiskTypeVmmigrationV1alpha1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  computeEngineDiskTypeUnspecified("COMPUTE_ENGINE_DISK_TYPE_UNSPECIFIED"),
  computeEngineDiskTypeStandard("COMPUTE_ENGINE_DISK_TYPE_STANDARD"),
  computeEngineDiskTypeSsd("COMPUTE_ENGINE_DISK_TYPE_SSD"),
  computeEngineDiskTypeBalanced("COMPUTE_ENGINE_DISK_TYPE_BALANCED");

  static BootDiskDefaultsDiskTypeVmmigrationV1alpha1 fromValue(String value) =>
      switch (value) {
        "COMPUTE_ENGINE_DISK_TYPE_UNSPECIFIED" =>
          .computeEngineDiskTypeUnspecified,
        "COMPUTE_ENGINE_DISK_TYPE_STANDARD" => .computeEngineDiskTypeStandard,
        "COMPUTE_ENGINE_DISK_TYPE_SSD" => .computeEngineDiskTypeSsd,
        "COMPUTE_ENGINE_DISK_TYPE_BALANCED" => .computeEngineDiskTypeBalanced,
        _ => throw ArgumentError(
          'Unknown BootDiskDefaultsDiskTypeVmmigrationV1alpha1 value: $value',
        ),
      };
}
