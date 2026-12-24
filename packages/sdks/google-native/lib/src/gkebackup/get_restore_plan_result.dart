// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'restore_config_response.dart';

/// Result data returned by getRestorePlan.
class const GetRestorePlanResult({
  /// Immutable. A reference to the BackupPlan from which Backups may be used as the source for Restores created via this RestorePlan. Format: `projects/*/locations/*/backupPlans/*`.
  final String? backupPlan,

  /// Immutable. The target cluster into which Restores created via this RestorePlan will restore data. NOTE: the cluster's region must be the same as the RestorePlan. Valid formats: - `projects/*/locations/*/clusters/*` - `projects/*/zones/*/clusters/*`
  final String? cluster,

  /// The timestamp when this RestorePlan resource was created.
  final String? createTime,

  /// Optional. User specified descriptive string for this RestorePlan.
  final String? description,

  /// `etag` is used for optimistic concurrency control as a way to help prevent simultaneous updates of a restore from overwriting each other. It is strongly suggested that systems make use of the `etag` in the read-modify-write cycle to perform restore updates in order to avoid race conditions: An `etag` is returned in the response to `GetRestorePlan`, and systems are expected to put that etag in the request to `UpdateRestorePlan` or `DeleteRestorePlan` to ensure that their change will be applied to the same version of the resource.
  final String? etag,

  /// Optional. A set of custom labels supplied by user.
  final Map<String, String>? labels,

  /// The full name of the RestorePlan resource. Format: `projects/*/locations/*/restorePlans/*`.
  final String? name,

  /// Configuration of Restores created via this RestorePlan.
  final RestoreConfigResponse? restoreConfig,

  /// State of the RestorePlan. This State field reflects the various stages a RestorePlan can be in during the Create operation.
  final String? state,

  /// Human-readable description of why RestorePlan is in the current `state`
  final String? stateReason,

  /// Server generated global unique identifier of [UUID](https://en.wikipedia.org/wiki/Universally_unique_identifier) format.
  final String? uid,

  /// The timestamp when this RestorePlan resource was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPlan': ?backupPlan,
      'cluster': ?cluster,
      'createTime': ?createTime,
      'description': ?description,
      'etag': ?etag,
      'labels': ?labels,
      'name': ?name,
      'restoreConfig': ?restoreConfig?.toMap(),
      'state': ?state,
      'stateReason': ?stateReason,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPlan: pulumi.decodeOptional(map['backupPlan'], pulumi.decodeString),
      cluster: pulumi.decodeOptional(map['cluster'], pulumi.decodeString),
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
    );
  }
}
