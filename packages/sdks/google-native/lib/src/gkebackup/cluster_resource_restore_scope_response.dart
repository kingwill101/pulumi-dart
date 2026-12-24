// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_kind_response.dart';

/// Defines the scope of cluster-scoped resources to restore. Some group kinds are not reasonable choices for a restore, and will cause an error if selected here. Any scope selection that would restore "all valid" resources automatically excludes these group kinds. - gkebackup.gke.io/BackupJob - gkebackup.gke.io/RestoreJob - metrics.k8s.io/NodeMetrics - migration.k8s.io/StorageState - migration.k8s.io/StorageVersionMigration - Node - snapshot.storage.k8s.io/VolumeSnapshotContent - storage.k8s.io/CSINode Some group kinds are driven by restore configuration elsewhere, and will cause an error if selected here. - Namespace - PersistentVolume
class const ClusterResourceRestoreScopeResponse({
  /// Optional. If True, all valid cluster-scoped resources will be restored. Mutually exclusive to any other field in the message.
  required final pulumi.Input<bool> allGroupKinds,

  /// Optional. A list of cluster-scoped resource group kinds to NOT restore from the backup. If specified, all valid cluster-scoped resources will be restored except for those specified in the list. Mutually exclusive to any other field in the message.
  required final pulumi.Input<List<GroupKindResponse>> excludedGroupKinds,

  /// Optional. If True, no cluster-scoped resources will be restored. This has the same restore scope as if the message is not defined. Mutually exclusive to any other field in the message.
  required final pulumi.Input<bool> noGroupKinds,

  /// Optional. A list of cluster-scoped resource group kinds to restore from the backup. If specified, only the selected resources will be restored. Mutually exclusive to any other field in the message.
  required final pulumi.Input<List<GroupKindResponse>> selectedGroupKinds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allGroupKinds': allGroupKinds,
      'excludedGroupKinds':
          pulumi.Input.mapInputValue<
            List<GroupKindResponse>,
            List<Map<String, dynamic>>
          >(
            excludedGroupKinds,
            (value) =>
                pulumi.Input.encodeList<
                  GroupKindResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'noGroupKinds': noGroupKinds,
      'selectedGroupKinds':
          pulumi.Input.mapInputValue<
            List<GroupKindResponse>,
            List<Map<String, dynamic>>
          >(
            selectedGroupKinds,
            (value) =>
                pulumi.Input.encodeList<
                  GroupKindResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allGroupKinds: pulumi.decodeInput(
        map['allGroupKinds'],
        pulumi.decodeBool,
      ),
      excludedGroupKinds: pulumi.decodeInput(
        map['excludedGroupKinds'],
        (value) => pulumi.decodeObjectList(value, GroupKindResponse.fromMap),
      ),
      noGroupKinds: pulumi.decodeInput(map['noGroupKinds'], pulumi.decodeBool),
      selectedGroupKinds: pulumi.decodeInput(
        map['selectedGroupKinds'],
        (value) => pulumi.decodeObjectList(value, GroupKindResponse.fromMap),
      ),
    );
  }
}
