import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the EncryptionType of the managed disk. It is set to
/// DiskWithVMGuestState for encryption of the managed disk along with VMGuestState
/// blob, VMGuestStateOnly for encryption of just the VMGuestState blob, and
/// NonPersistedTPM for not persisting firmware state in the VMGuestState blob..
/// **Note:** It can be set for only Confidential VMs.
enum SecurityEncryptionTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  vMGuestStateOnly("VMGuestStateOnly"),
  diskWithVMGuestState("DiskWithVMGuestState"),
  nonPersistedTPM("NonPersistedTPM");

  static SecurityEncryptionTypes fromValue(String value) => switch (value) {
    "VMGuestStateOnly" => .vMGuestStateOnly,
    "DiskWithVMGuestState" => .diskWithVMGuestState,
    "NonPersistedTPM" => .nonPersistedTPM,
    _ => throw ArgumentError('Unknown SecurityEncryptionTypes value: $value'),
  };
}
