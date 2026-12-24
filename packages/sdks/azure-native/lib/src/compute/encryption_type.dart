import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of key used to encrypt the data of the disk.
enum EncryptionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  encryptionAtRestWithPlatformKey("EncryptionAtRestWithPlatformKey"),
  encryptionAtRestWithCustomerKey("EncryptionAtRestWithCustomerKey"),
  encryptionAtRestWithPlatformAndCustomerKeys(
    "EncryptionAtRestWithPlatformAndCustomerKeys",
  );

  static EncryptionType fromValue(String value) => switch (value) {
    "EncryptionAtRestWithPlatformKey" => .encryptionAtRestWithPlatformKey,
    "EncryptionAtRestWithCustomerKey" => .encryptionAtRestWithCustomerKey,
    "EncryptionAtRestWithPlatformAndCustomerKeys" =>
      .encryptionAtRestWithPlatformAndCustomerKeys,
    _ => throw ArgumentError('Unknown EncryptionType value: $value'),
  };
}
