import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Specifies the mechanism to be used to restore volume data. Default: VOLUME_DATA_RESTORE_POLICY_UNSPECIFIED (will be treated as NO_VOLUME_DATA_RESTORATION).
enum RestoreConfigVolumeDataRestorePolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  volumeDataRestorePolicyUnspecified("VOLUME_DATA_RESTORE_POLICY_UNSPECIFIED"),
  restoreVolumeDataFromBackup("RESTORE_VOLUME_DATA_FROM_BACKUP"),
  reuseVolumeHandleFromBackup("REUSE_VOLUME_HANDLE_FROM_BACKUP"),
  noVolumeDataRestoration("NO_VOLUME_DATA_RESTORATION");

  static RestoreConfigVolumeDataRestorePolicy fromValue(String value) =>
      switch (value) {
        "VOLUME_DATA_RESTORE_POLICY_UNSPECIFIED" =>
          .volumeDataRestorePolicyUnspecified,
        "RESTORE_VOLUME_DATA_FROM_BACKUP" => .restoreVolumeDataFromBackup,
        "REUSE_VOLUME_HANDLE_FROM_BACKUP" => .reuseVolumeHandleFromBackup,
        "NO_VOLUME_DATA_RESTORATION" => .noVolumeDataRestoration,
        _ => throw ArgumentError(
          'Unknown RestoreConfigVolumeDataRestorePolicy value: $value',
        ),
      };
}
