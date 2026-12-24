// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'patch_deployment_instance_filter.dart';
import 'patch_deployment_one_time_schedule.dart';
import 'patch_deployment_patch_config.dart';
import 'patch_deployment_recurring_schedule.dart';
import 'patch_deployment_rollout.dart';

/// {@template pulumi_osconfig_patch_deployment_patch_deployment_args_doc}
/// The set of arguments for PatchDeployment.
/// {@endtemplate}
/// {@macro pulumi_osconfig_patch_deployment_patch_deployment_args_doc}
class const PatchDeploymentArgs({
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
  required final pulumi.Input<PatchDeploymentInstanceFilter> instanceFilter,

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
  required final pulumi.Input<String> patchDeploymentId,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Schedule recurring executions.
  /// Structure is documented below.
  final pulumi.Input<PatchDeploymentRecurringSchedule?>? recurringSchedule,

  /// Rollout strategy of the patch job.
  /// Structure is documented below.
  final pulumi.Input<PatchDeploymentRollout?>? rollout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'duration': ?duration,
      'instanceFilter':
          pulumi.Input.mapInputValue<
            PatchDeploymentInstanceFilter,
            Map<String, dynamic>
          >(instanceFilter, (value) => value.toMap()),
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
      'patchDeploymentId': patchDeploymentId,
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      instanceFilter: pulumi.decodeObjectInput(
        map['instanceFilter'],
        PatchDeploymentInstanceFilter.fromMap,
      ),
      oneTimeSchedule: pulumi.decodeOptionalObjectInput(
        map['oneTimeSchedule'],
        PatchDeploymentOneTimeSchedule.fromMap,
      ),
      patchConfig: pulumi.decodeOptionalObjectInput(
        map['patchConfig'],
        PatchDeploymentPatchConfig.fromMap,
      ),
      patchDeploymentId: pulumi.decodeInput(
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
    );
  }
}
