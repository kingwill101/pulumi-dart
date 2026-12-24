import 'package:pulumi/pulumi.dart' as pulumi;

/// Provisioning type of the performance-related parameters of the pool, such as throughput and IOPS.
enum StoragePoolPerformanceProvisioningType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  advanced("ADVANCED"),
  standard("STANDARD"),
  unspecified("UNSPECIFIED");

  static StoragePoolPerformanceProvisioningType fromValue(String value) =>
      switch (value) {
        "ADVANCED" => .advanced,
        "STANDARD" => .standard,
        "UNSPECIFIED" => .unspecified,
        _ => throw ArgumentError(
          'Unknown StoragePoolPerformanceProvisioningType value: $value',
        ),
      };
}
