// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BackupOntapSource({
  /// The UUID of the ONTAP source snapshot.
  final pulumi.Input<String?>? snapshotUuid,

  /// Name of the storage pool. This must be specified for creating backups for ONTAP mode volumes.
  /// Format: `projects/{{project}}/locations/{{location}}/storagePools/{{storage_pool_id}}`
  required final pulumi.Input<String> storagePool,

  /// The UUID of the ONTAP source volume.
  required final pulumi.Input<String> volumeUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'snapshotUuid': ?snapshotUuid,
      'storagePool': storagePool,
      'volumeUuid': volumeUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      snapshotUuid: pulumi.decodeOptionalInput(
        map['snapshotUuid'],
        pulumi.decodeString,
      ),
      storagePool: pulumi.decodeInput(map['storagePool'], pulumi.decodeString),
      volumeUuid: pulumi.decodeInput(map['volumeUuid'], pulumi.decodeString),
    );
  }
}
