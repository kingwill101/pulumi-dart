// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'invocation_job_input_data_config.dart';
import 'invocation_job_output_data_config.dart';
import 'invocation_job_timeouts.dart';
import 'invocation_job_vpc_config.dart';

/// {@template pulumi_bedrockmodel_invocation_job_invocation_job_args_doc}
/// The set of arguments for InvocationJob.
/// {@endtemplate}
/// {@macro pulumi_bedrockmodel_invocation_job_invocation_job_args_doc}
class const InvocationJobArgs({
  /// Location of the input data for the batch inference job. See `inputDataConfig` Block below.
  required final pulumi.Input<InvocationJobInputDataConfig> inputDataConfig,

  /// Name for the batch inference job.
  required final pulumi.Input<String> jobName,

  /// Identifier of the foundation model, or inference profile, to use for the batch inference job.
  required final pulumi.Input<String> modelId,

  /// Location where the results of the batch inference job are stored. See `outputDataConfig` Block below.
  required final pulumi.Input<InvocationJobOutputDataConfig> outputDataConfig,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the IAM service role that Amazon Bedrock can assume to carry out and manage the batch inference job. See [Create a service role for batch inference](https://docs.aws.amazon.com/bedrock/latest/userguide/batch-iam-sr.html).
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> roleArn,

  /// Whether to leave the batch inference job in its current state when destroying the resource, instead of stopping it.
  final pulumi.Input<bool?>? skipDestroy,

  /// Number of hours after which to force the batch inference job to time out.
  final pulumi.Input<int?>? timeoutDurationInHours,
  final pulumi.Input<InvocationJobTimeouts?>? timeouts,

  /// VPC configuration for the data used by the batch inference job. See `vpcConfig` Block below.
  final pulumi.Input<InvocationJobVpcConfig?>? vpcConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputDataConfig':
          pulumi.Input.mapInputValue<
            InvocationJobInputDataConfig,
            Map<String, dynamic>
          >(inputDataConfig, (value) => value.toMap()),
      'jobName': jobName,
      'modelId': modelId,
      'outputDataConfig':
          pulumi.Input.mapInputValue<
            InvocationJobOutputDataConfig,
            Map<String, dynamic>
          >(outputDataConfig, (value) => value.toMap()),
      'region': ?region,
      'roleArn': roleArn,
      'skipDestroy': ?skipDestroy,
      'timeoutDurationInHours': ?timeoutDurationInHours,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            InvocationJobTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'vpcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InvocationJobVpcConfig,
            Map<String, dynamic>
          >(vpcConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputDataConfig: pulumi.decodeObjectInput(
        map['inputDataConfig'],
        InvocationJobInputDataConfig.fromMap,
      ),
      jobName: pulumi.decodeInput(map['jobName'], pulumi.decodeString),
      modelId: pulumi.decodeInput(map['modelId'], pulumi.decodeString),
      outputDataConfig: pulumi.decodeObjectInput(
        map['outputDataConfig'],
        InvocationJobOutputDataConfig.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      skipDestroy: pulumi.decodeOptionalInput(
        map['skipDestroy'],
        pulumi.decodeBool,
      ),
      timeoutDurationInHours: pulumi.decodeOptionalInput(
        map['timeoutDurationInHours'],
        pulumi.decodeInt,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        InvocationJobTimeouts.fromMap,
      ),
      vpcConfig: pulumi.decodeOptionalObjectInput(
        map['vpcConfig'],
        InvocationJobVpcConfig.fromMap,
      ),
    );
  }
}
