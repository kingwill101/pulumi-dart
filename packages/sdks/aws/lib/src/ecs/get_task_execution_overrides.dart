// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_task_execution_overrides_container_override.dart';

class const GetTaskExecutionOverrides({
  /// One or more container overrides that are sent to a task. See below.
  final pulumi.Input<List<GetTaskExecutionOverridesContainerOverride>?>?
  containerOverrides,

  /// CPU override for the task.
  final pulumi.Input<String?>? cpu,

  /// ARN of the task execution role override for the task.
  final pulumi.Input<String?>? executionRoleArn,

  /// Memory override for the task.
  final pulumi.Input<String?>? memory,

  /// ARN of the role that containers in this task can assume.
  final pulumi.Input<String?>? taskRoleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetTaskExecutionOverridesContainerOverride>,
            List<Map<String, dynamic>>
          >(
            containerOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  GetTaskExecutionOverridesContainerOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cpu': ?cpu,
      'executionRoleArn': ?executionRoleArn,
      'memory': ?memory,
      'taskRoleArn': ?taskRoleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerOverrides: pulumi.decodeOptionalInput(
        map['containerOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTaskExecutionOverridesContainerOverride.fromMap,
        ),
      ),
      cpu: pulumi.decodeOptionalInput(map['cpu'], pulumi.decodeString),
      executionRoleArn: pulumi.decodeOptionalInput(
        map['executionRoleArn'],
        pulumi.decodeString,
      ),
      memory: pulumi.decodeOptionalInput(map['memory'], pulumi.decodeString),
      taskRoleArn: pulumi.decodeOptionalInput(
        map['taskRoleArn'],
        pulumi.decodeString,
      ),
    );
  }
}
