import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the EncryptionType of the managed disk. It is set to NonPersistedTPM for not persisting firmware state in the VMGuestState blob. NOTE: It can be set for only Confidential VMs.
enum SecurityEncryptionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nonPersistedTPM("NonPersistedTPM");

  static SecurityEncryptionType fromValue(String value) => switch (value) {
    "NonPersistedTPM" => .nonPersistedTPM,
    _ => throw ArgumentError('Unknown SecurityEncryptionType value: $value'),
  };
}
