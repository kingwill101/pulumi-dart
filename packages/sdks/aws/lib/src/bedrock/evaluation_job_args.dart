// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_job_evaluation_config.dart';
import 'evaluation_job_inference_config.dart';
import 'evaluation_job_output_data_config.dart';
import 'evaluation_job_timeouts.dart';

/// {@template pulumi_bedrock_evaluation_job_evaluation_job_args_doc}
/// The set of arguments for EvaluationJob.
/// {@endtemplate}
/// {@macro pulumi_bedrock_evaluation_job_evaluation_job_args_doc}
class const EvaluationJobArgs({
  /// Whether the evaluation job evaluates a model or a knowledge base. Valid values: `ModelEvaluation`, `RagEvaluation`.
  final pulumi.Input<String?>? applicationType,

  /// ARN of the customer managed KMS key to use to encrypt the evaluation job.
  final pulumi.Input<String?>? customerEncryptionKeyId,

  /// Configuration for either an automated or human-based evaluation job. See `evaluationConfig` Block below.
  required final pulumi.Input<EvaluationJobEvaluationConfig> evaluationConfig,

  /// Configuration for the inference model, or models, used for the evaluation job. See `inferenceConfig` Block below.
  required final pulumi.Input<EvaluationJobInferenceConfig> inferenceConfig,

  /// Description of the evaluation job.
  final pulumi.Input<String?>? jobDescription,

  /// Name for the evaluation job. Must be unique within your AWS account and Region, and consist of lowercase letters, numbers, and hyphens.
  required final pulumi.Input<String> jobName,

  /// Configuration for the Amazon S3 location where the results of the evaluation job are stored. See `outputDataConfig` Block below.
  required final pulumi.Input<EvaluationJobOutputDataConfig> outputDataConfig,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of an IAM service role that Amazon Bedrock can assume to perform tasks on your behalf. See [Required permissions for model evaluations](https://docs.aws.amazon.com/bedrock/latest/userguide/model-evaluation-security.html).
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> roleArn,

  /// Whether to leave the evaluation job in its current state when destroying the resource, instead of stopping it.
  final pulumi.Input<bool?>? skipDestroy,

  /// Map of tags to assign to the evaluation job. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<EvaluationJobTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationType': ?applicationType,
      'customerEncryptionKeyId': ?customerEncryptionKeyId,
      'evaluationConfig':
          pulumi.Input.mapInputValue<
            EvaluationJobEvaluationConfig,
            Map<String, dynamic>
          >(evaluationConfig, (value) => value.toMap()),
      'inferenceConfig':
          pulumi.Input.mapInputValue<
            EvaluationJobInferenceConfig,
            Map<String, dynamic>
          >(inferenceConfig, (value) => value.toMap()),
      'jobDescription': ?jobDescription,
      'jobName': jobName,
      'outputDataConfig':
          pulumi.Input.mapInputValue<
            EvaluationJobOutputDataConfig,
            Map<String, dynamic>
          >(outputDataConfig, (value) => value.toMap()),
      'region': ?region,
      'roleArn': roleArn,
      'skipDestroy': ?skipDestroy,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationJobTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationType: pulumi.decodeOptionalInput(
        map['applicationType'],
        pulumi.decodeString,
      ),
      customerEncryptionKeyId: pulumi.decodeOptionalInput(
        map['customerEncryptionKeyId'],
        pulumi.decodeString,
      ),
      evaluationConfig: pulumi.decodeObjectInput(
        map['evaluationConfig'],
        EvaluationJobEvaluationConfig.fromMap,
      ),
      inferenceConfig: pulumi.decodeObjectInput(
        map['inferenceConfig'],
        EvaluationJobInferenceConfig.fromMap,
      ),
      jobDescription: pulumi.decodeOptionalInput(
        map['jobDescription'],
        pulumi.decodeString,
      ),
      jobName: pulumi.decodeInput(map['jobName'], pulumi.decodeString),
      outputDataConfig: pulumi.decodeObjectInput(
        map['outputDataConfig'],
        EvaluationJobOutputDataConfig.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      skipDestroy: pulumi.decodeOptionalInput(
        map['skipDestroy'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        EvaluationJobTimeouts.fromMap,
      ),
    );
  }
}
