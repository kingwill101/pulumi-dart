// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_config_response.dart';
import 'retention_policy_response.dart';
import 'schedule_response.dart';

/// Result data returned by getBackupPlan.
class const GetBackupPlanResult({
  /// Optional. Defines the configuration of Backups created via this BackupPlan.
  final BackupConfigResponse? backupConfig,

  /// Optional. Defines a schedule for automatic Backup creation via this BackupPlan.
  final ScheduleResponse? backupSchedule,

  /// Immutable. The source cluster from which Backups will be created via this BackupPlan. Valid formats: - `projects/*/locations/*/clusters/*` - `projects/*/zones/*/clusters/*`
  final String? cluster,

  /// The timestamp when this BackupPlan resource was created.
  final String? createTime,

  /// Optional. This flag indicates whether this BackupPlan has been deactivated. Setting this field to True locks the BackupPlan such that no further updates will be allowed (except deletes), including the deactivated field itself. It also prevents any new Backups from being created via this BackupPlan (including scheduled Backups). Default: False
  final bool? deactivated,

  /// Optional. User specified descriptive string for this BackupPlan.
  final String? description,

  /// `etag` is used for optimistic concurrency control as a way to help prevent simultaneous updates of a backup plan from overwriting each other. It is strongly suggested that systems make use of the 'etag' in the read-modify-write cycle to perform BackupPlan updates in order to avoid race conditions: An `etag` is returned in the response to `GetBackupPlan`, and systems are expected to put that etag in the request to `UpdateBackupPlan` or `DeleteBackupPlan` to ensure that their change will be applied to the same version of the resource.
  final String? etag,

  /// Optional. A set of custom labels supplied by user.
  final Map<String, String>? labels,

  /// The full name of the BackupPlan resource. Format: `projects/*/locations/*/backupPlans/*`
  final String? name,

  /// The number of Kubernetes Pods backed up in the last successful Backup created via this BackupPlan.
  final int? protectedPodCount,

  /// Optional. RetentionPolicy governs lifecycle of Backups created under this plan.
  final RetentionPolicyResponse? retentionPolicy,

  /// State of the BackupPlan. This State field reflects the various stages a BackupPlan can be in during the Create operation. It will be set to "DEACTIVATED" if the BackupPlan is deactivated on an Update
  final String? state,

  /// Human-readable description of why BackupPlan is in the current `state`
  final String? stateReason,

  /// Server generated global unique identifier of [UUID](https://en.wikipedia.org/wiki/Universally_unique_identifier) format.
  final String? uid,

  /// The timestamp when this BackupPlan resource was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupConfig': ?backupConfig?.toMap(),
      'backupSchedule': ?backupSchedule?.toMap(),
      'cluster': ?cluster,
      'createTime': ?createTime,
      'deactivated': ?deactivated,
      'description': ?description,
      'etag': ?etag,
      'labels': ?labels,
      'name': ?name,
      'protectedPodCount': ?protectedPodCount,
      'retentionPolicy': ?retentionPolicy?.toMap(),
      'state': ?state,
      'stateReason': ?stateReason,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupConfig: pulumi.decodeNullableObject(
        map['backupConfig'],
        BackupConfigResponse.fromMap,
      ),
      backupSchedule: pulumi.decodeNullableObject(
        map['backupSchedule'],
        ScheduleResponse.fromMap,
      ),
      cluster: pulumi.decodeOptional(map['cluster'], pulumi.decodeString),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deactivated: pulumi.decodeOptional(map['deactivated'], pulumi.decodeBool),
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
      protectedPodCount: pulumi.decodeOptional(
        map['protectedPodCount'],
        pulumi.decodeInt,
      ),
      retentionPolicy: pulumi.decodeNullableObject(
        map['retentionPolicy'],
        RetentionPolicyResponse.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateReason: pulumi.decodeOptional(
        map['stateReason'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
