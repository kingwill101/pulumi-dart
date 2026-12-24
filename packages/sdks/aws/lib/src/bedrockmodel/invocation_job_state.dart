// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'invocation_job_input_data_config.dart';
import 'invocation_job_output_data_config.dart';
import 'invocation_job_timeouts.dart';
import 'invocation_job_vpc_config.dart';

/// Input properties used for looking up and filtering InvocationJob resources.
class const InvocationJobState({
  /// Time at which the batch inference job ended.
  final pulumi.Input<String?>? endTime,

  /// Number of records that failed to process in the batch inference job.
  final pulumi.Input<int?>? errorRecordCount,

  /// Location of the input data for the batch inference job. See `inputDataConfig` Block below.
  final pulumi.Input<InvocationJobInputDataConfig?>? inputDataConfig,

  /// ARN of the batch inference job.
  final pulumi.Input<String?>? jobArn,

  /// Time at which the batch inference job times or timed out.
  final pulumi.Input<String?>? jobExpirationTime,

  /// Name for the batch inference job.
  final pulumi.Input<String?>? jobName,

  /// Identifier of the foundation model, or inference profile, to use for the batch inference job.
  final pulumi.Input<String?>? modelId,

  /// Invocation endpoint used for the batch inference job.
  final pulumi.Input<String?>? modelInvocationType,

  /// Location where the results of the batch inference job are stored. See `outputDataConfig` Block below.
  final pulumi.Input<InvocationJobOutputDataConfig?>? outputDataConfig,

  /// Number of records that have been processed in the batch inference job.
  final pulumi.Input<int?>? processedRecordCount,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the IAM service role that Amazon Bedrock can assume to carry out and manage the batch inference job. See [Create a service role for batch inference](https://docs.aws.amazon.com/bedrock/latest/userguide/batch-iam-sr.html).
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? roleArn,

  /// Whether to leave the batch inference job in its current state when destroying the resource, instead of stopping it.
  final pulumi.Input<bool?>? skipDestroy,

  /// Status of the batch inference job.
  final pulumi.Input<String?>? status,

  /// Time at which the batch inference job was submitted.
  final pulumi.Input<String?>? submitTime,

  /// Number of records that were successfully processed in the batch inference job.
  final pulumi.Input<int?>? successRecordCount,

  /// Number of hours after which to force the batch inference job to time out.
  final pulumi.Input<int?>? timeoutDurationInHours,
  final pulumi.Input<InvocationJobTimeouts?>? timeouts,

  /// Total number of records in the batch inference job.
  final pulumi.Input<int?>? totalRecordCount,

  /// VPC configuration for the data used by the batch inference job. See `vpcConfig` Block below.
  final pulumi.Input<InvocationJobVpcConfig?>? vpcConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': ?endTime,
      'errorRecordCount': ?errorRecordCount,
      'inputDataConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InvocationJobInputDataConfig,
            Map<String, dynamic>
          >(inputDataConfig, (value) => value.toMap()),
      'jobArn': ?jobArn,
      'jobExpirationTime': ?jobExpirationTime,
      'jobName': ?jobName,
      'modelId': ?modelId,
      'modelInvocationType': ?modelInvocationType,
      'outputDataConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InvocationJobOutputDataConfig,
            Map<String, dynamic>
          >(outputDataConfig, (value) => value.toMap()),
      'processedRecordCount': ?processedRecordCount,
      'region': ?region,
      'roleArn': ?roleArn,
      'skipDestroy': ?skipDestroy,
      'status': ?status,
      'submitTime': ?submitTime,
      'successRecordCount': ?successRecordCount,
      'timeoutDurationInHours': ?timeoutDurationInHours,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            InvocationJobTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'totalRecordCount': ?totalRecordCount,
      'vpcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InvocationJobVpcConfig,
            Map<String, dynamic>
          >(vpcConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      errorRecordCount: pulumi.decodeOptionalInput(
        map['errorRecordCount'],
        pulumi.decodeInt,
      ),
      inputDataConfig: pulumi.decodeOptionalObjectInput(
        map['inputDataConfig'],
        InvocationJobInputDataConfig.fromMap,
      ),
      jobArn: pulumi.decodeOptionalInput(map['jobArn'], pulumi.decodeString),
      jobExpirationTime: pulumi.decodeOptionalInput(
        map['jobExpirationTime'],
        pulumi.decodeString,
      ),
      jobName: pulumi.decodeOptionalInput(map['jobName'], pulumi.decodeString),
      modelId: pulumi.decodeOptionalInput(map['modelId'], pulumi.decodeString),
      modelInvocationType: pulumi.decodeOptionalInput(
        map['modelInvocationType'],
        pulumi.decodeString,
      ),
      outputDataConfig: pulumi.decodeOptionalObjectInput(
        map['outputDataConfig'],
        InvocationJobOutputDataConfig.fromMap,
      ),
      processedRecordCount: pulumi.decodeOptionalInput(
        map['processedRecordCount'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      skipDestroy: pulumi.decodeOptionalInput(
        map['skipDestroy'],
        pulumi.decodeBool,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      submitTime: pulumi.decodeOptionalInput(
        map['submitTime'],
        pulumi.decodeString,
      ),
      successRecordCount: pulumi.decodeOptionalInput(
        map['successRecordCount'],
        pulumi.decodeInt,
      ),
      timeoutDurationInHours: pulumi.decodeOptionalInput(
        map['timeoutDurationInHours'],
        pulumi.decodeInt,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        InvocationJobTimeouts.fromMap,
      ),
      totalRecordCount: pulumi.decodeOptionalInput(
        map['totalRecordCount'],
        pulumi.decodeInt,
      ),
      vpcConfig: pulumi.decodeOptionalObjectInput(
        map['vpcConfig'],
        InvocationJobVpcConfig.fromMap,
      ),
    );
  }
}
