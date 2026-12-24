import 'package:pulumi/pulumi.dart' as pulumi;

/// Controls whether the domain can be transferred to another registrar.
enum ManagementSettingsTransferLockStateDomainsV1alpha2(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  transferLockStateUnspecified("TRANSFER_LOCK_STATE_UNSPECIFIED"),
  unlocked("UNLOCKED"),
  locked("LOCKED");

  static ManagementSettingsTransferLockStateDomainsV1alpha2 fromValue(
    String value,
  ) => switch (value) {
    "TRANSFER_LOCK_STATE_UNSPECIFIED" => .transferLockStateUnspecified,
    "UNLOCKED" => .unlocked,
    "LOCKED" => .locked,
    _ => throw ArgumentError(
      'Unknown ManagementSettingsTransferLockStateDomainsV1alpha2 value: $value',
    ),
  };
}
