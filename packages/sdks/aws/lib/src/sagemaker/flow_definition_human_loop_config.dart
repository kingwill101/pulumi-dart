// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_definition_human_loop_config_public_workforce_task_price.dart';

class const FlowDefinitionHumanLoopConfig({
  /// ARN of the human task user interface.
  required final pulumi.Input<String> humanTaskUiArn,

  /// Defines the amount of money paid to an Amazon Mechanical Turk worker for each task performed. See Public Workforce Task Price details below.
  final pulumi.Input<FlowDefinitionHumanLoopConfigPublicWorkforceTaskPrice?>?
  publicWorkforceTaskPrice,

  /// The length of time that a task remains available for review by human workers. Valid value range between `1` and `864000`.
  final pulumi.Input<int?>? taskAvailabilityLifetimeInSeconds,

  /// The number of distinct workers who will perform the same task on each object. Valid value range between `1` and `3`.
  required final pulumi.Input<int> taskCount,

  /// A description for the human worker task.
  required final pulumi.Input<String> taskDescription,

  /// An array of keywords used to describe the task so that workers can discover the task.
  final pulumi.Input<List<String>?>? taskKeywords,

  /// The amount of time that a worker has to complete a task. The default value is `3600` seconds.
  final pulumi.Input<int?>? taskTimeLimitInSeconds,

  /// A title for the human worker task.
  required final pulumi.Input<String> taskTitle,

  /// ARN of the human task user interface. ARN of a team of workers. For Public workforces see [AWS Docs](https://docs.aws.amazon.com/sagemaker/latest/dg/sms-workforce-management-public.html).
  required final pulumi.Input<String> workteamArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'humanTaskUiArn': humanTaskUiArn,
      'publicWorkforceTaskPrice':
          ?pulumi.Input.mapOptionalInputValue<
            FlowDefinitionHumanLoopConfigPublicWorkforceTaskPrice,
            Map<String, dynamic>
          >(publicWorkforceTaskPrice, (value) => value.toMap()),
      'taskAvailabilityLifetimeInSeconds': ?taskAvailabilityLifetimeInSeconds,
      'taskCount': taskCount,
      'taskDescription': taskDescription,
      'taskKeywords': ?taskKeywords,
      'taskTimeLimitInSeconds': ?taskTimeLimitInSeconds,
      'taskTitle': taskTitle,
      'workteamArn': workteamArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      humanTaskUiArn: pulumi.decodeInput(
        map['humanTaskUiArn'],
        pulumi.decodeString,
      ),
      publicWorkforceTaskPrice: pulumi.decodeOptionalObjectInput(
        map['publicWorkforceTaskPrice'],
        FlowDefinitionHumanLoopConfigPublicWorkforceTaskPrice.fromMap,
      ),
      taskAvailabilityLifetimeInSeconds: pulumi.decodeOptionalInput(
        map['taskAvailabilityLifetimeInSeconds'],
        pulumi.decodeInt,
      ),
      taskCount: pulumi.decodeInput(map['taskCount'], pulumi.decodeInt),
      taskDescription: pulumi.decodeInput(
        map['taskDescription'],
        pulumi.decodeString,
      ),
      taskKeywords: pulumi.decodeOptionalInput(
        map['taskKeywords'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      taskTimeLimitInSeconds: pulumi.decodeOptionalInput(
        map['taskTimeLimitInSeconds'],
        pulumi.decodeInt,
      ),
      taskTitle: pulumi.decodeInput(map['taskTitle'], pulumi.decodeString),
      workteamArn: pulumi.decodeInput(map['workteamArn'], pulumi.decodeString),
    );
  }
}
