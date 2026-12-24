// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_workflow_config_invocation_config.dart';

/// {@template pulumi_dataform_repository_workflow_config_repository_workflow_config_args_doc}
/// The set of arguments for RepositoryWorkflowConfig.
/// {@endtemplate}
/// {@macro pulumi_dataform_repository_workflow_config_repository_workflow_config_args_doc}
class const RepositoryWorkflowConfigArgs({
  /// Optional. Optional schedule (in cron format) for automatic creation of compilation results.
  final pulumi.Input<String?>? cronSchedule,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Disables automatic creation of workflow invocations.
  final pulumi.Input<bool?>? disabled,

  /// Optional. If left unset, a default InvocationConfig will be used.
  /// Structure is documented below.
  final pulumi.Input<RepositoryWorkflowConfigInvocationConfig?>?
  invocationConfig,

  /// The workflow's name.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// A reference to the region
  final pulumi.Input<String?>? region,

  /// The name of the release config whose releaseCompilationResult should be executed. Must be in the format projects/*/locations/*/repositories/*/releaseConfigs/*.
  required final pulumi.Input<String> releaseConfig,

  /// A reference to the Dataform repository
  final pulumi.Input<String?>? repository,

  /// Optional. Specifies the time zone to be used when interpreting cronSchedule. Must be a time zone name from the time zone database (https://en.wikipedia.org/wiki/List_of_tz_database_time_zones). If left unspecified, the default is UTC.
  final pulumi.Input<String?>? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cronSchedule': ?cronSchedule,
      'deletionPolicy': ?deletionPolicy,
      'disabled': ?disabled,
      'invocationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryWorkflowConfigInvocationConfig,
            Map<String, dynamic>
          >(invocationConfig, (value) => value.toMap()),
      'name': ?name,
      'project': ?project,
      'region': ?region,
      'releaseConfig': releaseConfig,
      'repository': ?repository,
      'timeZone': ?timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cronSchedule: pulumi.decodeOptionalInput(
        map['cronSchedule'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      invocationConfig: pulumi.decodeOptionalObjectInput(
        map['invocationConfig'],
        RepositoryWorkflowConfigInvocationConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      releaseConfig: pulumi.decodeInput(
        map['releaseConfig'],
        pulumi.decodeString,
      ),
      repository: pulumi.decodeOptionalInput(
        map['repository'],
        pulumi.decodeString,
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
    );
  }
}
