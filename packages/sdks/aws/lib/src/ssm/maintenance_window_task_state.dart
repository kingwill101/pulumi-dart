// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'maintenance_window_task_target.dart';
import 'maintenance_window_task_task_invocation_parameters.dart';

/// Input properties used for looking up and filtering MaintenanceWindowTask resources.
class const MaintenanceWindowTaskState({
  /// The ARN of the maintenance window task.
  final pulumi.Input<String?>? arn,

  /// Indicates whether tasks should continue to run after the cutoff time specified in the maintenance windows is reached. Valid values are `CONTINUE_TASK` and `CANCEL_TASK`.
  final pulumi.Input<String?>? cutoffBehavior,

  /// The description of the maintenance window task.
  final pulumi.Input<String?>? description,

  /// The maximum number of targets this task can be run for in parallel.
  final pulumi.Input<String?>? maxConcurrency,

  /// The maximum number of errors allowed before this task stops being scheduled.
  final pulumi.Input<String?>? maxErrors,

  /// The name of the maintenance window task.
  final pulumi.Input<String?>? name,

  /// The priority of the task in the Maintenance Window, the lower the number the higher the priority. Tasks in a Maintenance Window are scheduled in priority order with tasks that have the same priority scheduled in parallel.
  final pulumi.Input<int?>? priority,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The role that should be assumed when executing the task. If a role is not provided, Systems Manager uses your account's service-linked role. If no service-linked role for Systems Manager exists in your account, it is created for you.
  final pulumi.Input<String?>? serviceRoleArn,

  /// The targets (either instances or window target IDs). Instances are specified using Key=InstanceIds,Values=instanceid1,instanceid2. Window target IDs are specified using Key=WindowTargetIds,Values=window target id1, window target id2.
  final pulumi.Input<List<MaintenanceWindowTaskTarget>?>? targets,

  /// The ARN of the task to execute.
  final pulumi.Input<String?>? taskArn,

  /// Configuration block with parameters for task execution.
  final pulumi.Input<MaintenanceWindowTaskTaskInvocationParameters?>?
  taskInvocationParameters,

  /// The type of task being registered. Valid values: `AUTOMATION`, `LAMBDA`, `RUN_COMMAND` or `STEP_FUNCTIONS`.
  final pulumi.Input<String?>? taskType,

  /// The ID of the maintenance window to register the task with.
  final pulumi.Input<String?>? windowId,

  /// The ID of the maintenance window task.
  final pulumi.Input<String?>? windowTaskId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'cutoffBehavior': ?cutoffBehavior,
      'description': ?description,
      'maxConcurrency': ?maxConcurrency,
      'maxErrors': ?maxErrors,
      'name': ?name,
      'priority': ?priority,
      'region': ?region,
      'serviceRoleArn': ?serviceRoleArn,
      'targets':
          ?pulumi.Input.mapOptionalInputValue<
            List<MaintenanceWindowTaskTarget>,
            List<Map<String, dynamic>>
          >(
            targets,
            (value) =>
                pulumi.Input.encodeList<
                  MaintenanceWindowTaskTarget,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'taskArn': ?taskArn,
      'taskInvocationParameters':
          ?pulumi.Input.mapOptionalInputValue<
            MaintenanceWindowTaskTaskInvocationParameters,
            Map<String, dynamic>
          >(taskInvocationParameters, (value) => value.toMap()),
      'taskType': ?taskType,
      'windowId': ?windowId,
      'windowTaskId': ?windowTaskId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      cutoffBehavior: pulumi.decodeOptionalInput(
        map['cutoffBehavior'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      maxConcurrency: pulumi.decodeOptionalInput(
        map['maxConcurrency'],
        pulumi.decodeString,
      ),
      maxErrors: pulumi.decodeOptionalInput(
        map['maxErrors'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceRoleArn: pulumi.decodeOptionalInput(
        map['serviceRoleArn'],
        pulumi.decodeString,
      ),
      targets: pulumi.decodeOptionalInput(
        map['targets'],
        (value) =>
            pulumi.decodeObjectList(value, MaintenanceWindowTaskTarget.fromMap),
      ),
      taskArn: pulumi.decodeOptionalInput(map['taskArn'], pulumi.decodeString),
      taskInvocationParameters: pulumi.decodeOptionalObjectInput(
        map['taskInvocationParameters'],
        MaintenanceWindowTaskTaskInvocationParameters.fromMap,
      ),
      taskType: pulumi.decodeOptionalInput(
        map['taskType'],
        pulumi.decodeString,
      ),
      windowId: pulumi.decodeOptionalInput(
        map['windowId'],
        pulumi.decodeString,
      ),
      windowTaskId: pulumi.decodeOptionalInput(
        map['windowTaskId'],
        pulumi.decodeString,
      ),
    );
  }
}
