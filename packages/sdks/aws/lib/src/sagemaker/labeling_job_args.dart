// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'labeling_job_human_task_config.dart';
import 'labeling_job_input_config.dart';
import 'labeling_job_labeling_job_algorithms_config.dart';
import 'labeling_job_output_config.dart';
import 'labeling_job_stopping_condition.dart';

/// {@template pulumi_sagemaker_labeling_job_labeling_job_args_doc}
/// The set of arguments for LabelingJob.
/// {@endtemplate}
/// {@macro pulumi_sagemaker_labeling_job_labeling_job_args_doc}
class const LabelingJobArgs({
  /// Configuration information required for human workers to complete a labeling task. Fields are documented below.
  required final pulumi.Input<LabelingJobHumanTaskConfig> humanTaskConfig,

  /// Input data for the labeling job. Fields are documented below.
  required final pulumi.Input<LabelingJobInputConfig> inputConfig,

  /// Attribute name to use for the label in the output manifest file.
  required final pulumi.Input<String> labelAttributeName,

  /// S3 URI of the file that defines the categories used to label the data objects.
  final pulumi.Input<String?>? labelCategoryConfigS3Uri,

  /// Information required to perform automated data labeling.. Fields are documented below.
  final pulumi.Input<LabelingJobLabelingJobAlgorithmsConfig?>?
  labelingJobAlgorithmsConfig,

  /// Name of the labeling job.
  required final pulumi.Input<String> labelingJobName,

  /// Location of the output data. Fields are documented below.
  required final pulumi.Input<LabelingJobOutputConfig> outputConfig,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of IAM role that Amazon SageMaker assumes to perform tasks during data labeling.
  required final pulumi.Input<String> roleArn,

  /// Conditions for stopping a labeling job. If any of the conditions are met, the job is automatically stopped. Fields are documented below.
  final pulumi.Input<List<LabelingJobStoppingCondition>?>? stoppingConditions,

  /// A mapping of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'humanTaskConfig':
          pulumi.Input.mapInputValue<
            LabelingJobHumanTaskConfig,
            Map<String, dynamic>
          >(humanTaskConfig, (value) => value.toMap()),
      'inputConfig':
          pulumi.Input.mapInputValue<
            LabelingJobInputConfig,
            Map<String, dynamic>
          >(inputConfig, (value) => value.toMap()),
      'labelAttributeName': labelAttributeName,
      'labelCategoryConfigS3Uri': ?labelCategoryConfigS3Uri,
      'labelingJobAlgorithmsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            LabelingJobLabelingJobAlgorithmsConfig,
            Map<String, dynamic>
          >(labelingJobAlgorithmsConfig, (value) => value.toMap()),
      'labelingJobName': labelingJobName,
      'outputConfig':
          pulumi.Input.mapInputValue<
            LabelingJobOutputConfig,
            Map<String, dynamic>
          >(outputConfig, (value) => value.toMap()),
      'region': ?region,
      'roleArn': roleArn,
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      humanTaskConfig: pulumi.decodeObjectInput(
        map['humanTaskConfig'],
        LabelingJobHumanTaskConfig.fromMap,
      ),
      inputConfig: pulumi.decodeObjectInput(
        map['inputConfig'],
        LabelingJobInputConfig.fromMap,
      ),
      labelAttributeName: pulumi.decodeInput(
        map['labelAttributeName'],
        pulumi.decodeString,
      ),
      labelCategoryConfigS3Uri: pulumi.decodeOptionalInput(
        map['labelCategoryConfigS3Uri'],
        pulumi.decodeString,
      ),
      labelingJobAlgorithmsConfig: pulumi.decodeOptionalObjectInput(
        map['labelingJobAlgorithmsConfig'],
        LabelingJobLabelingJobAlgorithmsConfig.fromMap,
      ),
      labelingJobName: pulumi.decodeInput(
        map['labelingJobName'],
        pulumi.decodeString,
      ),
      outputConfig: pulumi.decodeObjectInput(
        map['outputConfig'],
        LabelingJobOutputConfig.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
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
    );
  }
}
