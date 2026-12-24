import 'package:pulumi/pulumi.dart' as pulumi;

/// Protection state of the backup engine
enum ProtectedItemState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInvalid("Invalid"),
  valueIRPending("IRPending"),
  valueProtected("Protected"),
  valueProtectionError("ProtectionError"),
  valueProtectionStopped("ProtectionStopped"),
  valueProtectionPaused("ProtectionPaused"),
  valueBackupsSuspended("BackupsSuspended");

  static ProtectedItemState fromValue(String value) => switch (value) {
    "Invalid" => .valueInvalid,
    "IRPending" => .valueIRPending,
    "Protected" => .valueProtected,
    "ProtectionError" => .valueProtectionError,
    "ProtectionStopped" => .valueProtectionStopped,
    "ProtectionPaused" => .valueProtectionPaused,
    "BackupsSuspended" => .valueBackupsSuspended,
    _ => throw ArgumentError('Unknown ProtectedItemState value: $value'),
  };
}
