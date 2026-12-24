// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'one_time_schedule_response_osconfig_v1beta.dart';
import 'patch_config_response_osconfig_v1beta.dart';
import 'patch_instance_filter_response_osconfig_v1beta.dart';
import 'patch_rollout_response_osconfig_v1beta.dart';
import 'recurring_schedule_response_osconfig_v1beta.dart';

/// Result data returned by getPatchDeployment.
class const GetPatchDeploymentOsconfigV1betaResult({
  /// Time the patch deployment was created. Timestamp is in [RFC3339](https://www.ietf.org/rfc/rfc3339.txt) text format.
  final String? createTime,

  /// Optional. Description of the patch deployment. Length of the description is limited to 1024 characters.
  final String? description,

  /// Optional. Duration of the patch. After the duration ends, the patch times out.
  final String? duration,

  /// VM instances to patch.
  final PatchInstanceFilterResponseOsconfigV1beta? instanceFilter,

  /// The last time a patch job was started by this deployment. Timestamp is in [RFC3339](https://www.ietf.org/rfc/rfc3339.txt) text format.
  final String? lastExecuteTime,

  /// Unique name for the patch deployment resource in a project. The patch deployment name is in the form: `projects/{project_id}/patchDeployments/{patch_deployment_id}`. This field is ignored when you create a new patch deployment.
  final String? name,

  /// Schedule a one-time execution.
  final OneTimeScheduleResponseOsconfigV1beta? oneTimeSchedule,

  /// Optional. Patch configuration that is applied.
  final PatchConfigResponseOsconfigV1beta? patchConfig,

  /// Schedule recurring executions.
  final RecurringScheduleResponseOsconfigV1beta? recurringSchedule,

  /// Optional. Rollout strategy of the patch job.
  final PatchRolloutResponseOsconfigV1beta? rollout,

  /// Current state of the patch deployment.
  final String? state,

  /// Time the patch deployment was last updated. Timestamp is in [RFC3339](https://www.ietf.org/rfc/rfc3339.txt) text format.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'duration': ?duration,
      'instanceFilter': ?instanceFilter?.toMap(),
      'lastExecuteTime': ?lastExecuteTime,
      'name': ?name,
      'oneTimeSchedule': ?oneTimeSchedule?.toMap(),
      'patchConfig': ?patchConfig?.toMap(),
      'recurringSchedule': ?recurringSchedule?.toMap(),
      'rollout': ?rollout?.toMap(),
      'state': ?state,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      duration: pulumi.decodeOptional(map['duration'], pulumi.decodeString),
      instanceFilter: pulumi.decodeNullableObject(
        map['instanceFilter'],
        PatchInstanceFilterResponseOsconfigV1beta.fromMap,
      ),
      lastExecuteTime: pulumi.decodeOptional(
        map['lastExecuteTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      oneTimeSchedule: pulumi.decodeNullableObject(
        map['oneTimeSchedule'],
        OneTimeScheduleResponseOsconfigV1beta.fromMap,
      ),
      patchConfig: pulumi.decodeNullableObject(
        map['patchConfig'],
        PatchConfigResponseOsconfigV1beta.fromMap,
      ),
      recurringSchedule: pulumi.decodeNullableObject(
        map['recurringSchedule'],
        RecurringScheduleResponseOsconfigV1beta.fromMap,
      ),
      rollout: pulumi.decodeNullableObject(
        map['rollout'],
        PatchRolloutResponseOsconfigV1beta.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
