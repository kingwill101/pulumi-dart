// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'one_time_schedule_response.dart';
import 'patch_config_response.dart';
import 'patch_instance_filter_response.dart';
import 'patch_rollout_response.dart';
import 'recurring_schedule_response.dart';

/// Result data returned by getPatchDeployment.
class const GetPatchDeploymentResult({
  /// Time the patch deployment was created. Timestamp is in [RFC3339](https://www.ietf.org/rfc/rfc3339.txt) text format.
  final String? createTime,

  /// Optional. Description of the patch deployment. Length of the description is limited to 1024 characters.
  final String? description,

  /// Optional. Duration of the patch. After the duration ends, the patch times out.
  final String? duration,

  /// VM instances to patch.
  final PatchInstanceFilterResponse? instanceFilter,

  /// The last time a patch job was started by this deployment. Timestamp is in [RFC3339](https://www.ietf.org/rfc/rfc3339.txt) text format.
  final String? lastExecuteTime,

  /// Unique name for the patch deployment resource in a project. The patch deployment name is in the form: `projects/{project_id}/patchDeployments/{patch_deployment_id}`. This field is ignored when you create a new patch deployment.
  final String? name,

  /// Schedule a one-time execution.
  final OneTimeScheduleResponse? oneTimeSchedule,

  /// Optional. Patch configuration that is applied.
  final PatchConfigResponse? patchConfig,

  /// Schedule recurring executions.
  final RecurringScheduleResponse? recurringSchedule,

  /// Optional. Rollout strategy of the patch job.
  final PatchRolloutResponse? rollout,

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
        PatchInstanceFilterResponse.fromMap,
      ),
      lastExecuteTime: pulumi.decodeOptional(
        map['lastExecuteTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      oneTimeSchedule: pulumi.decodeNullableObject(
        map['oneTimeSchedule'],
        OneTimeScheduleResponse.fromMap,
      ),
      patchConfig: pulumi.decodeNullableObject(
        map['patchConfig'],
        PatchConfigResponse.fromMap,
      ),
      recurringSchedule: pulumi.decodeNullableObject(
        map['recurringSchedule'],
        RecurringScheduleResponse.fromMap,
      ),
      rollout: pulumi.decodeNullableObject(
        map['rollout'],
        PatchRolloutResponse.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
