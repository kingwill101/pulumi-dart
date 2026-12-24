// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'patch_deployment_instance_filter.dart';
import 'patch_deployment_one_time_schedule.dart';
import 'patch_deployment_patch_config.dart';
import 'patch_deployment_recurring_schedule.dart';
import 'patch_deployment_rollout.dart';

/// Input properties used for looking up and filtering PatchDeployment resources.
class const PatchDeploymentState({
  /// Time the patch deployment was created. Timestamp is in RFC3339 text format.
  /// A timestamp in RFC3339 UTC "Zulu" format, accurate to nanoseconds. Example: "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Description of the patch deployment. Length of the description is limited to 1024 characters.
  final pulumi.Input<String?>? description,

  /// Duration of the patch. After the duration ends, the patch times out.
  /// A duration in seconds with up to nine fractional digits, terminated by 's'. Example: "3.5s"
  final pulumi.Input<String?>? duration,

  /// VM instances to patch.
  /// Structure is documented below.
  final pulumi.Input<PatchDeploymentInstanceFilter?>? instanceFilter,

  /// The last time a patch job was started by this deployment. Timestamp is in RFC3339 text format.
  /// A timestamp in RFC3339 UTC "Zulu" format, accurate to nanoseconds. Example: "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? lastExecuteTime,

  /// Unique name for the patch deployment resource in a project.
  /// The patch deployment name is in the form: projects/{project_id}/patchDeployments/{patchDeploymentId}.
  final pulumi.Input<String?>? name,

  /// Schedule a one-time execution.
  /// Structure is documented below.
  final pulumi.Input<PatchDeploymentOneTimeSchedule?>? oneTimeSchedule,

  /// Patch configuration that is applied.
  /// Structure is documented below.
  final pulumi.Input<PatchDeploymentPatchConfig?>? patchConfig,

  /// A name for the patch deployment in the project. When creating a name the following rules apply:
  /// * Must contain only lowercase letters, numbers, and hyphens.
  /// * Must start with a letter.
  /// * Must be between 1-63 characters.
  /// * Must end with a number or a letter.
  /// * Must be unique within the project.
  final pulumi.Input<String?>? patchDeploymentId,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Schedule recurring executions.
  /// Structure is documented below.
  final pulumi.Input<PatchDeploymentRecurringSchedule?>? recurringSchedule,

  /// Rollout strategy of the patch job.
  /// Structure is documented below.
  final pulumi.Input<PatchDeploymentRollout?>? rollout,

  /// Time the patch deployment was last updated. Timestamp is in RFC3339 text format.
  /// A timestamp in RFC3339 UTC "Zulu" format, accurate to nanoseconds. Example: "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'duration': ?duration,
      'instanceFilter':
          ?pulumi.Input.mapOptionalInputValue<
            PatchDeploymentInstanceFilter,
            Map<String, dynamic>
          >(instanceFilter, (value) => value.toMap()),
      'lastExecuteTime': ?lastExecuteTime,
      'name': ?name,
      'oneTimeSchedule':
          ?pulumi.Input.mapOptionalInputValue<
            PatchDeploymentOneTimeSchedule,
            Map<String, dynamic>
          >(oneTimeSchedule, (value) => value.toMap()),
      'patchConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PatchDeploymentPatchConfig,
            Map<String, dynamic>
          >(patchConfig, (value) => value.toMap()),
      'patchDeploymentId': ?patchDeploymentId,
      'project': ?project,
      'recurringSchedule':
          ?pulumi.Input.mapOptionalInputValue<
            PatchDeploymentRecurringSchedule,
            Map<String, dynamic>
          >(recurringSchedule, (value) => value.toMap()),
      'rollout':
          ?pulumi.Input.mapOptionalInputValue<
            PatchDeploymentRollout,
            Map<String, dynamic>
          >(rollout, (value) => value.toMap()),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeString,
      ),
      instanceFilter: pulumi.decodeOptionalObjectInput(
        map['instanceFilter'],
        PatchDeploymentInstanceFilter.fromMap,
      ),
      lastExecuteTime: pulumi.decodeOptionalInput(
        map['lastExecuteTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      oneTimeSchedule: pulumi.decodeOptionalObjectInput(
        map['oneTimeSchedule'],
        PatchDeploymentOneTimeSchedule.fromMap,
      ),
      patchConfig: pulumi.decodeOptionalObjectInput(
        map['patchConfig'],
        PatchDeploymentPatchConfig.fromMap,
      ),
      patchDeploymentId: pulumi.decodeOptionalInput(
        map['patchDeploymentId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      recurringSchedule: pulumi.decodeOptionalObjectInput(
        map['recurringSchedule'],
        PatchDeploymentRecurringSchedule.fromMap,
      ),
      rollout: pulumi.decodeOptionalObjectInput(
        map['rollout'],
        PatchDeploymentRollout.fromMap,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
