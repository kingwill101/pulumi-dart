// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_job_definition_eks_property.dart';
import 'get_job_definition_node_property.dart';
import 'get_job_definition_retry_strategy.dart';
import 'get_job_definition_timeout.dart';

/// Result data returned by getJobDefinition.
class const GetJobDefinitionResult({
  final String? arn,

  /// ARN prefix of the job definition.
  final String? arnPrefix,

  /// Orchestration type of the compute environment.
  final String? containerOrchestrationType,

  /// Properties that are specific to Amazon EKS based jobs. This must not be specified for Amazon ECS based job definitions. See `eksProperties` below.
  final List<GetJobDefinitionEksProperty>? eksProperties,

  /// ARN
  final String? id,

  /// Name of the volume.
  final String? name,

  /// Properties specific to multi-node parallel jobs. See `nodeProperties` below.
  final List<GetJobDefinitionNodeProperty>? nodeProperties,
  final String? region,

  /// Retry strategy to use for failed jobs that are submitted with this job definition. See `retryStrategy` below.
  final List<GetJobDefinitionRetryStrategy>? retryStrategies,
  final int? revision,

  /// Scheduling priority for jobs that are submitted with this job definition. This only affects jobs in job queues with a fair share policy. Jobs with a higher scheduling priority are scheduled before jobs with a lower scheduling priority.
  final int? schedulingPriority,
  final String? status,

  /// Map of tags assigned to the resource.
  final Map<String, String>? tags,

  /// Timeout configuration for jobs that are submitted with this job definition, after which AWS Batch terminates your jobs if they have not finished. See `timeout` below.
  final List<GetJobDefinitionTimeout>? timeouts,

  /// Type of resource to assign to a container. The supported resources include `GPU`, `MEMORY`, and `VCPU`.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'arnPrefix': ?arnPrefix,
      'containerOrchestrationType': ?containerOrchestrationType,
      'eksProperties': ?switch (eksProperties) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetJobDefinitionEksProperty,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'name': ?name,
      'nodeProperties': ?switch (nodeProperties) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetJobDefinitionNodeProperty,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      'retryStrategies': ?switch (retryStrategies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetJobDefinitionRetryStrategy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'revision': ?revision,
      'schedulingPriority': ?schedulingPriority,
      'status': ?status,
      'tags': ?tags,
      'timeouts': ?switch (timeouts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetJobDefinitionTimeout,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      arnPrefix: pulumi.decodeOptional(map['arnPrefix'], pulumi.decodeString),
      containerOrchestrationType: pulumi.decodeOptional(
        map['containerOrchestrationType'],
        pulumi.decodeString,
      ),
      eksProperties: pulumi.decodeOptional(
        map['eksProperties'],
        (value) =>
            pulumi.decodeObjectList(value, GetJobDefinitionEksProperty.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nodeProperties: pulumi.decodeOptional(
        map['nodeProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionNodeProperty.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      retryStrategies: pulumi.decodeOptional(
        map['retryStrategies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionRetryStrategy.fromMap,
        ),
      ),
      revision: pulumi.decodeOptional(map['revision'], pulumi.decodeInt),
      schedulingPriority: pulumi.decodeOptional(
        map['schedulingPriority'],
        pulumi.decodeInt,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptional(
        map['timeouts'],
        (value) =>
            pulumi.decodeObjectList(value, GetJobDefinitionTimeout.fromMap),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
