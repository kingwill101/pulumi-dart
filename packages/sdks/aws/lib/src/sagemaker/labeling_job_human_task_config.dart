// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'labeling_job_human_task_config_annotation_consolidation_config.dart';
import 'labeling_job_human_task_config_public_workforce_task_price.dart';
import 'labeling_job_human_task_config_ui_config.dart';

class const LabelingJobHumanTaskConfig({
  /// How labels are consolidated across human workers. Fields are documented below.
  final pulumi.Input<LabelingJobHumanTaskConfigAnnotationConsolidationConfig?>?
  annotationConsolidationConfig,

  /// Maximum number of data objects that can be labeled by human workers at the same time.
  final pulumi.Input<int?>? maxConcurrentTaskCount,

  /// Number of human workers that will label an object.
  required final pulumi.Input<int> numberOfHumanWorkersPerDataObject,

  /// ARN of a Lambda function that is run before a data object is sent to a human worker.
  final pulumi.Input<String?>? preHumanTaskLambdaArn,

  /// Price to pay for each task performed by an Amazon Mechanical Turk worker. Fields are documented below.
  final pulumi.Input<LabelingJobHumanTaskConfigPublicWorkforceTaskPrice?>?
  publicWorkforceTaskPrice,

  /// length of time that a task remains available for labeling by human workers.
  final pulumi.Input<int?>? taskAvailabilityLifetimeInSeconds,

  /// Description of the task.
  required final pulumi.Input<String> taskDescription,

  /// Keywords used to describe the task.
  final pulumi.Input<List<String>?>? taskKeywords,

  /// Amount of time that a worker has to complete a task.
  required final pulumi.Input<int> taskTimeLimitInSeconds,

  /// Title for the task.
  required final pulumi.Input<String> taskTitle,

  /// Information about the user interface that workers use to complete the labeling task. Fields are documented below.
  required final pulumi.Input<LabelingJobHumanTaskConfigUiConfig> uiConfig,

  /// ARN of the work team assigned to complete the tasks.
  required final pulumi.Input<String> workteamArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotationConsolidationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            LabelingJobHumanTaskConfigAnnotationConsolidationConfig,
            Map<String, dynamic>
          >(annotationConsolidationConfig, (value) => value.toMap()),
      'maxConcurrentTaskCount': ?maxConcurrentTaskCount,
      'numberOfHumanWorkersPerDataObject': numberOfHumanWorkersPerDataObject,
      'preHumanTaskLambdaArn': ?preHumanTaskLambdaArn,
      'publicWorkforceTaskPrice':
          ?pulumi.Input.mapOptionalInputValue<
            LabelingJobHumanTaskConfigPublicWorkforceTaskPrice,
            Map<String, dynamic>
          >(publicWorkforceTaskPrice, (value) => value.toMap()),
      'taskAvailabilityLifetimeInSeconds': ?taskAvailabilityLifetimeInSeconds,
      'taskDescription': taskDescription,
      'taskKeywords': ?taskKeywords,
      'taskTimeLimitInSeconds': taskTimeLimitInSeconds,
      'taskTitle': taskTitle,
      'uiConfig':
          pulumi.Input.mapInputValue<
            LabelingJobHumanTaskConfigUiConfig,
            Map<String, dynamic>
          >(uiConfig, (value) => value.toMap()),
      'workteamArn': workteamArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotationConsolidationConfig: pulumi.decodeOptionalObjectInput(
        map['annotationConsolidationConfig'],
        LabelingJobHumanTaskConfigAnnotationConsolidationConfig.fromMap,
      ),
      maxConcurrentTaskCount: pulumi.decodeOptionalInput(
        map['maxConcurrentTaskCount'],
        pulumi.decodeInt,
      ),
      numberOfHumanWorkersPerDataObject: pulumi.decodeInput(
        map['numberOfHumanWorkersPerDataObject'],
        pulumi.decodeInt,
      ),
      preHumanTaskLambdaArn: pulumi.decodeOptionalInput(
        map['preHumanTaskLambdaArn'],
        pulumi.decodeString,
      ),
      publicWorkforceTaskPrice: pulumi.decodeOptionalObjectInput(
        map['publicWorkforceTaskPrice'],
        LabelingJobHumanTaskConfigPublicWorkforceTaskPrice.fromMap,
      ),
      taskAvailabilityLifetimeInSeconds: pulumi.decodeOptionalInput(
        map['taskAvailabilityLifetimeInSeconds'],
        pulumi.decodeInt,
      ),
      taskDescription: pulumi.decodeInput(
        map['taskDescription'],
        pulumi.decodeString,
      ),
      taskKeywords: pulumi.decodeOptionalInput(
        map['taskKeywords'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      taskTimeLimitInSeconds: pulumi.decodeInput(
        map['taskTimeLimitInSeconds'],
        pulumi.decodeInt,
      ),
      taskTitle: pulumi.decodeInput(map['taskTitle'], pulumi.decodeString),
      uiConfig: pulumi.decodeObjectInput(
        map['uiConfig'],
        LabelingJobHumanTaskConfigUiConfig.fromMap,
      ),
      workteamArn: pulumi.decodeInput(map['workteamArn'], pulumi.decodeString),
    );
  }
}
