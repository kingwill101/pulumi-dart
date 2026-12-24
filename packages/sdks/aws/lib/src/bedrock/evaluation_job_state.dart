// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_job_evaluation_config.dart';
import 'evaluation_job_inference_config.dart';
import 'evaluation_job_output_data_config.dart';
import 'evaluation_job_timeouts.dart';

/// Input properties used for looking up and filtering EvaluationJob resources.
class const EvaluationJobState({
  /// Whether the evaluation job evaluates a model or a knowledge base. Valid values: `ModelEvaluation`, `RagEvaluation`.
  final pulumi.Input<String?>? applicationType,

  /// Date and time the evaluation job was created.
  final pulumi.Input<String?>? createdAt,

  /// ARN of the customer managed KMS key to use to encrypt the evaluation job.
  final pulumi.Input<String?>? customerEncryptionKeyId,

  /// Configuration for either an automated or human-based evaluation job. See `evaluationConfig` Block below.
  final pulumi.Input<EvaluationJobEvaluationConfig?>? evaluationConfig,

  /// List of reasons the evaluation job failed to create, if applicable.
  final pulumi.Input<List<String>?>? failureMessages,

  /// Configuration for the inference model, or models, used for the evaluation job. See `inferenceConfig` Block below.
  final pulumi.Input<EvaluationJobInferenceConfig?>? inferenceConfig,

  /// ARN of the evaluation job.
  final pulumi.Input<String?>? jobArn,

  /// Description of the evaluation job.
  final pulumi.Input<String?>? jobDescription,

  /// Name for the evaluation job. Must be unique within your AWS account and Region, and consist of lowercase letters, numbers, and hyphens.
  final pulumi.Input<String?>? jobName,

  /// Whether the evaluation job is automated or human-based.
  final pulumi.Input<String?>? jobType,

  /// Date and time the evaluation job was last modified.
  final pulumi.Input<String?>? lastModifiedTime,

  /// Configuration for the Amazon S3 location where the results of the evaluation job are stored. See `outputDataConfig` Block below.
  final pulumi.Input<EvaluationJobOutputDataConfig?>? outputDataConfig,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of an IAM service role that Amazon Bedrock can assume to perform tasks on your behalf. See [Required permissions for model evaluations](https://docs.aws.amazon.com/bedrock/latest/userguide/model-evaluation-security.html).
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? roleArn,

  /// Whether to leave the evaluation job in its current state when destroying the resource, instead of stopping it.
  final pulumi.Input<bool?>? skipDestroy,

  /// Current status of the evaluation job.
  final pulumi.Input<String?>? status,

  /// Map of tags to assign to the evaluation job. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<EvaluationJobTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationType': ?applicationType,
      'createdAt': ?createdAt,
      'customerEncryptionKeyId': ?customerEncryptionKeyId,
      'evaluationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationJobEvaluationConfig,
            Map<String, dynamic>
          >(evaluationConfig, (value) => value.toMap()),
      'failureMessages': ?failureMessages,
      'inferenceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationJobInferenceConfig,
            Map<String, dynamic>
          >(inferenceConfig, (value) => value.toMap()),
      'jobArn': ?jobArn,
      'jobDescription': ?jobDescription,
      'jobName': ?jobName,
      'jobType': ?jobType,
      'lastModifiedTime': ?lastModifiedTime,
      'outputDataConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationJobOutputDataConfig,
            Map<String, dynamic>
          >(outputDataConfig, (value) => value.toMap()),
      'region': ?region,
      'roleArn': ?roleArn,
      'skipDestroy': ?skipDestroy,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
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
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      customerEncryptionKeyId: pulumi.decodeOptionalInput(
        map['customerEncryptionKeyId'],
        pulumi.decodeString,
      ),
      evaluationConfig: pulumi.decodeOptionalObjectInput(
        map['evaluationConfig'],
        EvaluationJobEvaluationConfig.fromMap,
      ),
      failureMessages: pulumi.decodeOptionalInput(
        map['failureMessages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      inferenceConfig: pulumi.decodeOptionalObjectInput(
        map['inferenceConfig'],
        EvaluationJobInferenceConfig.fromMap,
      ),
      jobArn: pulumi.decodeOptionalInput(map['jobArn'], pulumi.decodeString),
      jobDescription: pulumi.decodeOptionalInput(
        map['jobDescription'],
        pulumi.decodeString,
      ),
      jobName: pulumi.decodeOptionalInput(map['jobName'], pulumi.decodeString),
      jobType: pulumi.decodeOptionalInput(map['jobType'], pulumi.decodeString),
      lastModifiedTime: pulumi.decodeOptionalInput(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      outputDataConfig: pulumi.decodeOptionalObjectInput(
        map['outputDataConfig'],
        EvaluationJobOutputDataConfig.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      skipDestroy: pulumi.decodeOptionalInput(
        map['skipDestroy'],
        pulumi.decodeBool,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        EvaluationJobTimeouts.fromMap,
      ),
    );
  }
}
