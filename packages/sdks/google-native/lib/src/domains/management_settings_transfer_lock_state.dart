import 'package:pulumi/pulumi.dart' as pulumi;

/// Controls whether the domain can be transferred to another registrar.
enum ManagementSettingsTransferLockState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  transferLockStateUnspecified("TRANSFER_LOCK_STATE_UNSPECIFIED"),
  unlocked("UNLOCKED"),
  locked("LOCKED");

  static ManagementSettingsTransferLockState fromValue(String value) =>
      switch (value) {
        "TRANSFER_LOCK_STATE_UNSPECIFIED" => .transferLockStateUnspecified,
        "UNLOCKED" => .unlocked,
        "LOCKED" => .locked,
        _ => throw ArgumentError(
          'Unknown ManagementSettingsTransferLockState value: $value',
        ),
      };
}
