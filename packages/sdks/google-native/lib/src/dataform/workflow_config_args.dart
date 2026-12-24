// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'invocation_config.dart';

/// {@template pulumi_dataform_v1beta1_workflow_config_args_doc}
/// The set of arguments for WorkflowConfig.
/// {@endtemplate}
/// {@macro pulumi_dataform_v1beta1_workflow_config_args_doc}
class const WorkflowConfigArgs({
  /// Optional. Optional schedule (in cron format) for automatic execution of this workflow config.
  final pulumi.Input<String?>? cronSchedule,

  /// Optional. If left unset, a default InvocationConfig will be used.
  final pulumi.Input<InvocationConfig?>? invocationConfig,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// The name of the release config whose release_compilation_result should be executed. Must be in the format `projects/*/locations/*/repositories/*/releaseConfigs/*`.
  required final pulumi.Input<String> releaseConfig,
  required final pulumi.Input<String> repositoryId,

  /// Optional. Specifies the time zone to be used when interpreting cron_schedule. Must be a time zone name from the time zone database (https://en.wikipedia.org/wiki/List_of_tz_database_time_zones). If left unspecified, the default is UTC.
  final pulumi.Input<String?>? timeZone,

  /// Required. The ID to use for the workflow config, which will become the final component of the workflow config's resource name.
  required final pulumi.Input<String> workflowConfigId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cronSchedule': ?cronSchedule,
      'invocationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InvocationConfig,
            Map<String, dynamic>
          >(invocationConfig, (value) => value.toMap()),
      'location': ?location,
      'project': ?project,
      'releaseConfig': releaseConfig,
      'repositoryId': repositoryId,
      'timeZone': ?timeZone,
      'workflowConfigId': workflowConfigId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cronSchedule: pulumi.decodeOptionalInput(
        map['cronSchedule'],
        pulumi.decodeString,
      ),
      invocationConfig: pulumi.decodeOptionalObjectInput(
        map['invocationConfig'],
        InvocationConfig.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      releaseConfig: pulumi.decodeInput(
        map['releaseConfig'],
        pulumi.decodeString,
      ),
      repositoryId: pulumi.decodeInput(
        map['repositoryId'],
        pulumi.decodeString,
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
      workflowConfigId: pulumi.decodeInput(
        map['workflowConfigId'],
        pulumi.decodeString,
      ),
    );
  }
}
