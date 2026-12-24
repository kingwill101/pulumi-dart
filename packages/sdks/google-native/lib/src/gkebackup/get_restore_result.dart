// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'restore_config_response.dart';

/// Result data returned by getRestore.
class const GetRestoreResult({
  /// Immutable. A reference to the Backup used as the source from which this Restore will restore. Note that this Backup must be a sub-resource of the RestorePlan's backup_plan. Format: `projects/*/locations/*/backupPlans/*/backups/*`.
  final String? backup,

  /// The target cluster into which this Restore will restore data. Valid formats: - `projects/*/locations/*/clusters/*` - `projects/*/zones/*/clusters/*` Inherited from parent RestorePlan's cluster value.
  final String? cluster,

  /// Timestamp of when the restore operation completed.
  final String? completeTime,

  /// The timestamp when this Restore resource was created.
  final String? createTime,

  /// User specified descriptive string for this Restore.
  final String? description,

  /// `etag` is used for optimistic concurrency control as a way to help prevent simultaneous updates of a restore from overwriting each other. It is strongly suggested that systems make use of the `etag` in the read-modify-write cycle to perform restore updates in order to avoid race conditions: An `etag` is returned in the response to `GetRestore`, and systems are expected to put that etag in the request to `UpdateRestore` or `DeleteRestore` to ensure that their change will be applied to the same version of the resource.
  final String? etag,

  /// A set of custom labels supplied by user.
  final Map<String, String>? labels,

  /// The full name of the Restore resource. Format: `projects/*/locations/*/restorePlans/*/restores/*`
  final String? name,

  /// Number of resources excluded during the restore execution.
  final int? resourcesExcludedCount,

  /// Number of resources that failed to be restored during the restore execution.
  final int? resourcesFailedCount,

  /// Number of resources restored during the restore execution.
  final int? resourcesRestoredCount,

  /// Configuration of the Restore. Inherited from parent RestorePlan's restore_config.
  final RestoreConfigResponse? restoreConfig,

  /// The current state of the Restore.
  final String? state,

  /// Human-readable description of why the Restore is in its current state.
  final String? stateReason,

  /// Server generated global unique identifier of [UUID](https://en.wikipedia.org/wiki/Universally_unique_identifier) format.
  final String? uid,

  /// The timestamp when this Restore resource was last updated.
  final String? updateTime,

  /// Number of volumes restored during the restore execution.
  final int? volumesRestoredCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backup': ?backup,
      'cluster': ?cluster,
      'completeTime': ?completeTime,
      'createTime': ?createTime,
      'description': ?description,
      'etag': ?etag,
      'labels': ?labels,
      'name': ?name,
      'resourcesExcludedCount': ?resourcesExcludedCount,
      'resourcesFailedCount': ?resourcesFailedCount,
      'resourcesRestoredCount': ?resourcesRestoredCount,
      'restoreConfig': ?restoreConfig?.toMap(),
      'state': ?state,
      'stateReason': ?stateReason,
      'uid': ?uid,
      'updateTime': ?updateTime,
      'volumesRestoredCount': ?volumesRestoredCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backup: pulumi.decodeOptional(map['backup'], pulumi.decodeString),
      cluster: pulumi.decodeOptional(map['cluster'], pulumi.decodeString),
      completeTime: pulumi.decodeOptional(
        map['completeTime'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourcesExcludedCount: pulumi.decodeOptional(
        map['resourcesExcludedCount'],
        pulumi.decodeInt,
      ),
      resourcesFailedCount: pulumi.decodeOptional(
        map['resourcesFailedCount'],
        pulumi.decodeInt,
      ),
      resourcesRestoredCount: pulumi.decodeOptional(
        map['resourcesRestoredCount'],
        pulumi.decodeInt,
      ),
      restoreConfig: pulumi.decodeNullableObject(
        map['restoreConfig'],
        RestoreConfigResponse.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateReason: pulumi.decodeOptional(
        map['stateReason'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      volumesRestoredCount: pulumi.decodeOptional(
        map['volumesRestoredCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
