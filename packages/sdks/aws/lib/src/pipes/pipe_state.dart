// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipe_enrichment_parameters.dart';
import 'pipe_log_configuration.dart';
import 'pipe_source_parameters.dart';
import 'pipe_target_parameters.dart';

/// Input properties used for looking up and filtering Pipe resources.
class const PipeState({
  /// ARN of this pipe.
  final pulumi.Input<String?>? arn,

  /// Description of the pipe. At most 512 characters.
  final pulumi.Input<String?>? description,

  /// State the pipe should be in. One of: `RUNNING`, `STOPPED`.
  final pulumi.Input<String?>? desiredState,

  /// Enrichment resource of the pipe (typically an ARN). Read more about enrichment in the [User Guide](https://docs.aws.amazon.com/eventbridge/latest/userguide/eb-pipes.html#pipes-enrichment).
  final pulumi.Input<String?>? enrichment,

  /// Parameters to configure enrichment for the pipe. See `enrichmentParameters` Block for details.
  final pulumi.Input<PipeEnrichmentParameters?>? enrichmentParameters,

  /// Identifier of the AWS KMS customer managed key for EventBridge to use, if you choose to use a customer managed key to encrypt pipe data. The identifier can be the key ARN, KeyId, key alias, or key alias ARN. If not set, EventBridge uses an AWS owned key to encrypt pipe data.
  final pulumi.Input<String?>? kmsKeyIdentifier,

  /// Logging configuration settings for the pipe. See `logConfiguration` Block for details.
  final pulumi.Input<PipeLogConfiguration?>? logConfiguration,

  /// Name of the pipe. If omitted, the provider will assign a random, unique name. Conflicts with `namePrefix`.
  final pulumi.Input<String?>? name,

  /// Creates a unique name beginning with the specified prefix. Conflicts with `name`.
  final pulumi.Input<String?>? namePrefix,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the role that allows the pipe to send data to the target.
  final pulumi.Input<String?>? roleArn,

  /// Source resource of the pipe. This field typically requires an ARN. However, when using a self-managed Kafka cluster, you should use a different format. Instead of an ARN, use 'smk://' followed by the bootstrap server's address.
  final pulumi.Input<String?>? source,

  /// Parameters to configure a source for the pipe. See `sourceParameters` Block for details.
  final pulumi.Input<PipeSourceParameters?>? sourceParameters,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Target resource of the pipe (typically an ARN).
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? target,

  /// Parameters to configure a target for the pipe. See `targetParameters` Block for details.
  final pulumi.Input<PipeTargetParameters?>? targetParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'desiredState': ?desiredState,
      'enrichment': ?enrichment,
      'enrichmentParameters':
          ?pulumi.Input.mapOptionalInputValue<
            PipeEnrichmentParameters,
            Map<String, dynamic>
          >(enrichmentParameters, (value) => value.toMap()),
      'kmsKeyIdentifier': ?kmsKeyIdentifier,
      'logConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            PipeLogConfiguration,
            Map<String, dynamic>
          >(logConfiguration, (value) => value.toMap()),
      'name': ?name,
      'namePrefix': ?namePrefix,
      'region': ?region,
      'roleArn': ?roleArn,
      'source': ?source,
      'sourceParameters':
          ?pulumi.Input.mapOptionalInputValue<
            PipeSourceParameters,
            Map<String, dynamic>
          >(sourceParameters, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'target': ?target,
      'targetParameters':
          ?pulumi.Input.mapOptionalInputValue<
            PipeTargetParameters,
            Map<String, dynamic>
          >(targetParameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      desiredState: pulumi.decodeOptionalInput(
        map['desiredState'],
        pulumi.decodeString,
      ),
      enrichment: pulumi.decodeOptionalInput(
        map['enrichment'],
        pulumi.decodeString,
      ),
      enrichmentParameters: pulumi.decodeOptionalObjectInput(
        map['enrichmentParameters'],
        PipeEnrichmentParameters.fromMap,
      ),
      kmsKeyIdentifier: pulumi.decodeOptionalInput(
        map['kmsKeyIdentifier'],
        pulumi.decodeString,
      ),
      logConfiguration: pulumi.decodeOptionalObjectInput(
        map['logConfiguration'],
        PipeLogConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      sourceParameters: pulumi.decodeOptionalObjectInput(
        map['sourceParameters'],
        PipeSourceParameters.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
      targetParameters: pulumi.decodeOptionalObjectInput(
        map['targetParameters'],
        PipeTargetParameters.fromMap,
      ),
    );
  }
}
