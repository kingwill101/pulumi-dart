import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of encryption
enum EncryptionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEncryptionAtRestWithPlatformKey("EncryptionAtRestWithPlatformKey"),
  valueEncryptionAtRestWithCustomerManagedKey(
    "EncryptionAtRestWithCustomerManagedKey",
  );

  static EncryptionType fromValue(String value) => switch (value) {
    "EncryptionAtRestWithPlatformKey" => .valueEncryptionAtRestWithPlatformKey,
    "EncryptionAtRestWithCustomerManagedKey" =>
      .valueEncryptionAtRestWithCustomerManagedKey,
    _ => throw ArgumentError('Unknown EncryptionType value: $value'),
  };
}
