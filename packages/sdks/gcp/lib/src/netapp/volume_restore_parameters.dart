// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeRestoreParameters({
  /// Full name of the backup to use for creating this volume.
  /// `sourceSnapshot` and `sourceBackup` cannot be used simultaneously.
  /// Format: `projects/{{project}}/locations/{{location}}/backupVaults/{{backupVaultId}}/backups/{{backup}}`.
  final pulumi.Input<String?>? sourceBackup,

  /// Full name of the snapshot to use for creating this volume.
  /// `sourceSnapshot` and `sourceBackup` cannot be used simultaneously.
  /// Format: `projects/{{project}}/locations/{{location}}/volumes/{{volume}}/snapshots/{{snapshot}}`.
  final pulumi.Input<String?>? sourceSnapshot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceBackup': ?sourceBackup,
      'sourceSnapshot': ?sourceSnapshot,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceBackup: pulumi.decodeOptionalInput(
        map['sourceBackup'],
        pulumi.decodeString,
      ),
      sourceSnapshot: pulumi.decodeOptionalInput(
        map['sourceSnapshot'],
        pulumi.decodeString,
      ),
    );
  }
}
