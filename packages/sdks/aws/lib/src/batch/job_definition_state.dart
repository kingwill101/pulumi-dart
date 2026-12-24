// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_definition_eks_properties.dart';
import 'job_definition_retry_strategy.dart';
import 'job_definition_timeout.dart';

/// Input properties used for looking up and filtering JobDefinition resources.
class const JobDefinitionState({
  /// ARN of the job definition, includes revision (`:#`).
  final pulumi.Input<String?>? arn,

  /// ARN without the revision number.
  final pulumi.Input<String?>? arnPrefix,

  /// Valid [container properties](http://docs.aws.amazon.com/batch/latest/APIReference/API_RegisterJobDefinition.html) provided as a single valid JSON document. This parameter is only valid if the `type` parameter is `container`.
  final pulumi.Input<String?>? containerProperties,

  /// When updating a job definition a new revision is created. This parameter determines if the previous version is `deregistered` (`INACTIVE`) or left  `ACTIVE`. Defaults to `true`.
  final pulumi.Input<bool?>? deregisterOnNewRevision,

  /// Valid [ECS properties](http://docs.aws.amazon.com/batch/latest/APIReference/API_RegisterJobDefinition.html) provided as a single valid JSON document. This parameter is only valid if the `type` parameter is `container`.
  final pulumi.Input<String?>? ecsProperties,

  /// Valid EKS properties. This parameter is only valid if the `type` parameter is `container`.
  final pulumi.Input<JobDefinitionEksProperties?>? eksProperties,

  /// Name of the job definition.
  final pulumi.Input<String?>? name,

  /// Valid [node properties](http://docs.aws.amazon.com/batch/latest/APIReference/API_RegisterJobDefinition.html) provided as a single valid JSON document. This parameter is required if the `type` parameter is `multinode`.
  final pulumi.Input<String?>? nodeProperties,

  /// Parameter substitution placeholders to set in the job definition.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Platform capabilities required by the job definition. If no value is specified, it defaults to `EC2`. To run the job on Fargate resources, specify `FARGATE`.
  final pulumi.Input<List<String>?>? platformCapabilities,

  /// Whether to propagate the tags from the job definition to the corresponding Amazon ECS task. Default is `false`.
  final pulumi.Input<bool?>? propagateTags,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Retry strategy to use for failed jobs that are submitted with this job definition. Maximum number of `retryStrategy` is `1`.  Defined below.
  final pulumi.Input<JobDefinitionRetryStrategy?>? retryStrategy,

  /// Revision of the job definition.
  final pulumi.Input<int?>? revision,

  /// Scheduling priority of the job definition. This only affects jobs in job queues with a fair share policy. Jobs with a higher scheduling priority are scheduled before jobs with a lower scheduling priority. Allowed values `0` through `9999`.
  final pulumi.Input<int?>? schedulingPriority,

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Timeout for jobs so that if a job runs longer, AWS Batch terminates the job. Maximum number of `timeout` is `1`. Defined below.
  final pulumi.Input<JobDefinitionTimeout?>? timeout,

  /// Type of job definition. Must be `container` or `multinode`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'arnPrefix': ?arnPrefix,
      'containerProperties': ?containerProperties,
      'deregisterOnNewRevision': ?deregisterOnNewRevision,
      'ecsProperties': ?ecsProperties,
      'eksProperties':
          ?pulumi.Input.mapOptionalInputValue<
            JobDefinitionEksProperties,
            Map<String, dynamic>
          >(eksProperties, (value) => value.toMap()),
      'name': ?name,
      'nodeProperties': ?nodeProperties,
      'parameters': ?parameters,
      'platformCapabilities': ?platformCapabilities,
      'propagateTags': ?propagateTags,
      'region': ?region,
      'retryStrategy':
          ?pulumi.Input.mapOptionalInputValue<
            JobDefinitionRetryStrategy,
            Map<String, dynamic>
          >(retryStrategy, (value) => value.toMap()),
      'revision': ?revision,
      'schedulingPriority': ?schedulingPriority,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeout':
          ?pulumi.Input.mapOptionalInputValue<
            JobDefinitionTimeout,
            Map<String, dynamic>
          >(timeout, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      arnPrefix: pulumi.decodeOptionalInput(
        map['arnPrefix'],
        pulumi.decodeString,
      ),
      containerProperties: pulumi.decodeOptionalInput(
        map['containerProperties'],
        pulumi.decodeString,
      ),
      deregisterOnNewRevision: pulumi.decodeOptionalInput(
        map['deregisterOnNewRevision'],
        pulumi.decodeBool,
      ),
      ecsProperties: pulumi.decodeOptionalInput(
        map['ecsProperties'],
        pulumi.decodeString,
      ),
      eksProperties: pulumi.decodeOptionalObjectInput(
        map['eksProperties'],
        JobDefinitionEksProperties.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nodeProperties: pulumi.decodeOptionalInput(
        map['nodeProperties'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      platformCapabilities: pulumi.decodeOptionalInput(
        map['platformCapabilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      propagateTags: pulumi.decodeOptionalInput(
        map['propagateTags'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      retryStrategy: pulumi.decodeOptionalObjectInput(
        map['retryStrategy'],
        JobDefinitionRetryStrategy.fromMap,
      ),
      revision: pulumi.decodeOptionalInput(map['revision'], pulumi.decodeInt),
      schedulingPriority: pulumi.decodeOptionalInput(
        map['schedulingPriority'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeout: pulumi.decodeOptionalObjectInput(
        map['timeout'],
        JobDefinitionTimeout.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
