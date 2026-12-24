// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'labeling_job_human_task_config.dart';
import 'labeling_job_input_config.dart';
import 'labeling_job_label_counter.dart';
import 'labeling_job_labeling_job_algorithms_config.dart';
import 'labeling_job_output_config.dart';
import 'labeling_job_stopping_condition.dart';

/// Input properties used for looking up and filtering LabelingJob resources.
class const LabelingJobState({
  /// If the job failed, the reason that it failed.
  final pulumi.Input<String?>? failureReason,

  /// Configuration information required for human workers to complete a labeling task. Fields are documented below.
  final pulumi.Input<LabelingJobHumanTaskConfig?>? humanTaskConfig,

  /// Input data for the labeling job. Fields are documented below.
  final pulumi.Input<LabelingJobInputConfig?>? inputConfig,

  /// Unique identifier for work done as part of a labeling job.
  final pulumi.Input<String?>? jobReferenceCode,

  /// Attribute name to use for the label in the output manifest file.
  final pulumi.Input<String?>? labelAttributeName,

  /// S3 URI of the file that defines the categories used to label the data objects.
  final pulumi.Input<String?>? labelCategoryConfigS3Uri,

  /// A breakdown of the number of objects labeled.
  final pulumi.Input<List<LabelingJobLabelCounter>?>? labelCounters,

  /// Information required to perform automated data labeling.. Fields are documented below.
  final pulumi.Input<LabelingJobLabelingJobAlgorithmsConfig?>?
  labelingJobAlgorithmsConfig,

  /// ARN of the labeling job.
  final pulumi.Input<String?>? labelingJobArn,

  /// Name of the labeling job.
  final pulumi.Input<String?>? labelingJobName,

  /// Processing status of the labeling job.
  final pulumi.Input<String?>? labelingJobStatus,

  /// Location of the output data. Fields are documented below.
  final pulumi.Input<LabelingJobOutputConfig?>? outputConfig,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of IAM role that Amazon SageMaker assumes to perform tasks during data labeling.
  final pulumi.Input<String?>? roleArn,

  /// Conditions for stopping a labeling job. If any of the conditions are met, the job is automatically stopped. Fields are documented below.
  final pulumi.Input<List<LabelingJobStoppingCondition>?>? stoppingConditions,

  /// A mapping of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureReason': ?failureReason,
      'humanTaskConfig':
          ?pulumi.Input.mapOptionalInputValue<
            LabelingJobHumanTaskConfig,
            Map<String, dynamic>
          >(humanTaskConfig, (value) => value.toMap()),
      'inputConfig':
          ?pulumi.Input.mapOptionalInputValue<
            LabelingJobInputConfig,
            Map<String, dynamic>
          >(inputConfig, (value) => value.toMap()),
      'jobReferenceCode': ?jobReferenceCode,
      'labelAttributeName': ?labelAttributeName,
      'labelCategoryConfigS3Uri': ?labelCategoryConfigS3Uri,
      'labelCounters':
          ?pulumi.Input.mapOptionalInputValue<
            List<LabelingJobLabelCounter>,
            List<Map<String, dynamic>>
          >(
            labelCounters,
            (value) =>
                pulumi.Input.encodeList<
                  LabelingJobLabelCounter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'labelingJobAlgorithmsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            LabelingJobLabelingJobAlgorithmsConfig,
            Map<String, dynamic>
          >(labelingJobAlgorithmsConfig, (value) => value.toMap()),
      'labelingJobArn': ?labelingJobArn,
      'labelingJobName': ?labelingJobName,
      'labelingJobStatus': ?labelingJobStatus,
      'outputConfig':
          ?pulumi.Input.mapOptionalInputValue<
            LabelingJobOutputConfig,
            Map<String, dynamic>
          >(outputConfig, (value) => value.toMap()),
      'region': ?region,
      'roleArn': ?roleArn,
      'stoppingConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<LabelingJobStoppingCondition>,
            List<Map<String, dynamic>>
          >(
            stoppingConditions,
            (value) =>
                pulumi.Input.encodeList<
                  LabelingJobStoppingCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failureReason: pulumi.decodeOptionalInput(
        map['failureReason'],
        pulumi.decodeString,
      ),
      humanTaskConfig: pulumi.decodeOptionalObjectInput(
        map['humanTaskConfig'],
        LabelingJobHumanTaskConfig.fromMap,
      ),
      inputConfig: pulumi.decodeOptionalObjectInput(
        map['inputConfig'],
        LabelingJobInputConfig.fromMap,
      ),
      jobReferenceCode: pulumi.decodeOptionalInput(
        map['jobReferenceCode'],
        pulumi.decodeString,
      ),
      labelAttributeName: pulumi.decodeOptionalInput(
        map['labelAttributeName'],
        pulumi.decodeString,
      ),
      labelCategoryConfigS3Uri: pulumi.decodeOptionalInput(
        map['labelCategoryConfigS3Uri'],
        pulumi.decodeString,
      ),
      labelCounters: pulumi.decodeOptionalInput(
        map['labelCounters'],
        (value) =>
            pulumi.decodeObjectList(value, LabelingJobLabelCounter.fromMap),
      ),
      labelingJobAlgorithmsConfig: pulumi.decodeOptionalObjectInput(
        map['labelingJobAlgorithmsConfig'],
        LabelingJobLabelingJobAlgorithmsConfig.fromMap,
      ),
      labelingJobArn: pulumi.decodeOptionalInput(
        map['labelingJobArn'],
        pulumi.decodeString,
      ),
      labelingJobName: pulumi.decodeOptionalInput(
        map['labelingJobName'],
        pulumi.decodeString,
      ),
      labelingJobStatus: pulumi.decodeOptionalInput(
        map['labelingJobStatus'],
        pulumi.decodeString,
      ),
      outputConfig: pulumi.decodeOptionalObjectInput(
        map['outputConfig'],
        LabelingJobOutputConfig.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      stoppingConditions: pulumi.decodeOptionalInput(
        map['stoppingConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          LabelingJobStoppingCondition.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
