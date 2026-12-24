import 'package:pulumi/pulumi.dart' as pulumi;

/// Provisioning type of the byte capacity of the pool.
enum StoragePoolCapacityProvisioningType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  advanced("ADVANCED"),
  standard("STANDARD"),
  unspecified("UNSPECIFIED");

  static StoragePoolCapacityProvisioningType fromValue(String value) =>
      switch (value) {
        "ADVANCED" => .advanced,
        "STANDARD" => .standard,
        "UNSPECIFIED" => .unspecified,
        _ => throw ArgumentError(
          'Unknown StoragePoolCapacityProvisioningType value: $value',
        ),
      };
}
