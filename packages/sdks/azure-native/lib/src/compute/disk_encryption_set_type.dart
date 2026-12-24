import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of key used to encrypt the data of the disk.
enum DiskEncryptionSetType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  encryptionAtRestWithCustomerKey("EncryptionAtRestWithCustomerKey"),
  encryptionAtRestWithPlatformAndCustomerKeys(
    "EncryptionAtRestWithPlatformAndCustomerKeys",
  ),
  confidentialVmEncryptedWithCustomerKey(
    "ConfidentialVmEncryptedWithCustomerKey",
  );

  static DiskEncryptionSetType fromValue(String value) => switch (value) {
    "EncryptionAtRestWithCustomerKey" => .encryptionAtRestWithCustomerKey,
    "EncryptionAtRestWithPlatformAndCustomerKeys" =>
      .encryptionAtRestWithPlatformAndCustomerKeys,
    "ConfidentialVmEncryptedWithCustomerKey" =>
      .confidentialVmEncryptedWithCustomerKey,
    _ => throw ArgumentError('Unknown DiskEncryptionSetType value: $value'),
  };
}
