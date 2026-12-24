import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the SecurityType of the VM. Applicable for OS disks only.
enum DiskSecurityTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  trustedLaunch("TrustedLaunch"),
  confidentialVMVMGuestStateOnlyEncryptedWithPlatformKey(
    "ConfidentialVM_VMGuestStateOnlyEncryptedWithPlatformKey",
  ),
  confidentialVMDiskEncryptedWithPlatformKey(
    "ConfidentialVM_DiskEncryptedWithPlatformKey",
  ),
  confidentialVMDiskEncryptedWithCustomerKey(
    "ConfidentialVM_DiskEncryptedWithCustomerKey",
  ),
  confidentialVMNonPersistedTPM("ConfidentialVM_NonPersistedTPM");

  static DiskSecurityTypes fromValue(String value) => switch (value) {
    "TrustedLaunch" => .trustedLaunch,
    "ConfidentialVM_VMGuestStateOnlyEncryptedWithPlatformKey" =>
      .confidentialVMVMGuestStateOnlyEncryptedWithPlatformKey,
    "ConfidentialVM_DiskEncryptedWithPlatformKey" =>
      .confidentialVMDiskEncryptedWithPlatformKey,
    "ConfidentialVM_DiskEncryptedWithCustomerKey" =>
      .confidentialVMDiskEncryptedWithCustomerKey,
    "ConfidentialVM_NonPersistedTPM" => .confidentialVMNonPersistedTPM,
    _ => throw ArgumentError('Unknown DiskSecurityTypes value: $value'),
  };
}
