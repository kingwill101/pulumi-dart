import 'package:pulumi/pulumi.dart' as pulumi;

/// confidential VM encryption types
enum ConfidentialVMEncryptionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  encryptedVMGuestStateOnlyWithPmk("EncryptedVMGuestStateOnlyWithPmk"),
  encryptedWithPmk("EncryptedWithPmk"),
  encryptedWithCmk("EncryptedWithCmk"),
  nonPersistedTPM("NonPersistedTPM");

  static ConfidentialVMEncryptionType fromValue(String value) =>
      switch (value) {
        "EncryptedVMGuestStateOnlyWithPmk" => .encryptedVMGuestStateOnlyWithPmk,
        "EncryptedWithPmk" => .encryptedWithPmk,
        "EncryptedWithCmk" => .encryptedWithCmk,
        "NonPersistedTPM" => .nonPersistedTPM,
        _ => throw ArgumentError(
          'Unknown ConfidentialVMEncryptionType value: $value',
        ),
      };
}
