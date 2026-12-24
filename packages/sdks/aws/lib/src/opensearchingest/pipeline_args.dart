// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_buffer_options.dart';
import 'pipeline_encryption_at_rest_options.dart';
import 'pipeline_log_publishing_options.dart';
import 'pipeline_timeouts.dart';
import 'pipeline_vpc_options.dart';

/// {@template pulumi_opensearchingest_pipeline_pipeline_args_doc}
/// The set of arguments for Pipeline.
/// {@endtemplate}
/// {@macro pulumi_opensearchingest_pipeline_pipeline_args_doc}
class const PipelineArgs({
  /// Key-value pairs to configure persistent buffering for the pipeline. See `bufferOptions` below.
  final pulumi.Input<PipelineBufferOptions?>? bufferOptions,

  /// Key-value pairs to configure encryption for data that is written to a persistent buffer. See `encryptionAtRestOptions` below.
  final pulumi.Input<PipelineEncryptionAtRestOptions?>? encryptionAtRestOptions,

  /// Key-value pairs to configure log publishing. See `logPublishingOptions` below.
  final pulumi.Input<PipelineLogPublishingOptions?>? logPublishingOptions,

  /// Maximum pipeline capacity, in Ingestion Compute Units (ICUs).
  required final pulumi.Input<int> maxUnits,

  /// Minimum pipeline capacity, in Ingestion Compute Units (ICUs).
  required final pulumi.Input<int> minUnits,

  /// Pipeline configuration in YAML format. This argument accepts the pipeline configuration as a string or within a `.yaml` file. If you provide the configuration as a string, each new line must be escaped with `\n`.
  required final pulumi.Input<String> pipelineConfigurationBody,

  /// Name of the pipeline. Pipeline names are unique across the pipelines owned by an account within an AWS Region.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> pipelineName,

  /// ARN of the IAM role that grants the pipeline permission to access AWS resources.
  final pulumi.Input<String?>? pipelineRoleArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the pipeline. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<PipelineTimeouts?>? timeouts,

  /// Container for the values required to configure VPC access for the pipeline. If you don't specify these values, OpenSearch Ingestion creates the pipeline with a public endpoint. See `vpcOptions` below.
  final pulumi.Input<PipelineVpcOptions?>? vpcOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bufferOptions':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineBufferOptions,
            Map<String, dynamic>
          >(bufferOptions, (value) => value.toMap()),
      'encryptionAtRestOptions':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineEncryptionAtRestOptions,
            Map<String, dynamic>
          >(encryptionAtRestOptions, (value) => value.toMap()),
      'logPublishingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineLogPublishingOptions,
            Map<String, dynamic>
          >(logPublishingOptions, (value) => value.toMap()),
      'maxUnits': maxUnits,
      'minUnits': minUnits,
      'pipelineConfigurationBody': pipelineConfigurationBody,
      'pipelineName': pipelineName,
      'pipelineRoleArn': ?pipelineRoleArn,
      'region': ?region,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'vpcOptions':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineVpcOptions,
            Map<String, dynamic>
          >(vpcOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bufferOptions: pulumi.decodeOptionalObjectInput(
        map['bufferOptions'],
        PipelineBufferOptions.fromMap,
      ),
      encryptionAtRestOptions: pulumi.decodeOptionalObjectInput(
        map['encryptionAtRestOptions'],
        PipelineEncryptionAtRestOptions.fromMap,
      ),
      logPublishingOptions: pulumi.decodeOptionalObjectInput(
        map['logPublishingOptions'],
        PipelineLogPublishingOptions.fromMap,
      ),
      maxUnits: pulumi.decodeInput(map['maxUnits'], pulumi.decodeInt),
      minUnits: pulumi.decodeInput(map['minUnits'], pulumi.decodeInt),
      pipelineConfigurationBody: pulumi.decodeInput(
        map['pipelineConfigurationBody'],
        pulumi.decodeString,
      ),
      pipelineName: pulumi.decodeInput(
        map['pipelineName'],
        pulumi.decodeString,
      ),
      pipelineRoleArn: pulumi.decodeOptionalInput(
        map['pipelineRoleArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        PipelineTimeouts.fromMap,
      ),
      vpcOptions: pulumi.decodeOptionalObjectInput(
        map['vpcOptions'],
        PipelineVpcOptions.fromMap,
      ),
    );
  }
}
