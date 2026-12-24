// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_compute_environment_update_policy.dart';

/// Result data returned by getComputeEnvironment.
class const GetComputeEnvironmentResult({
  /// ARN of the compute environment.
  final String? arn,

  /// ARN of the underlying Amazon ECS cluster used by the compute environment.
  final String? ecsClusterArn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? region,

  /// ARN of the IAM role that allows AWS Batch to make calls to other AWS services on your behalf.
  final String? serviceRole,

  /// State of the compute environment (for example, `ENABLED` or `DISABLED`). If the state is `ENABLED`, then the compute environment accepts jobs from a queue and can scale out automatically based on queues.
  final String? state,

  /// Current status of the compute environment (for example, `CREATING` or `VALID`).
  final String? status,

  /// Short, human-readable string to provide additional details about the current status of the compute environment.
  final String? statusReason,

  /// Key-value map of resource tags
  final Map<String, String>? tags,

  /// Type of the compute environment (for example, `MANAGED` or `UNMANAGED`).
  final String? type,

  /// Number of vCPUs for an unmanaged compute environment. This parameter is only used for fair-share scheduling to ensure that each compute environment has the correct number of vCPUs when it is used in a fair-share job queue. Only valid when `type` is `UNMANAGED`.
  final int? unmanagedVcpus,

  /// Infrastructure update policy for the compute environment.
  final List<GetComputeEnvironmentUpdatePolicy>? updatePolicies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'ecsClusterArn': ?ecsClusterArn,
      'id': ?id,
      'name': ?name,
      'region': ?region,
      'serviceRole': ?serviceRole,
      'state': ?state,
      'status': ?status,
      'statusReason': ?statusReason,
      'tags': ?tags,
      'type': ?type,
      'unmanagedVcpus': ?unmanagedVcpus,
      'updatePolicies': ?switch (updatePolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetComputeEnvironmentUpdatePolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      ecsClusterArn: pulumi.decodeOptional(
        map['ecsClusterArn'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      serviceRole: pulumi.decodeOptional(
        map['serviceRole'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeOptional(
        map['statusReason'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      unmanagedVcpus: pulumi.decodeOptional(
        map['unmanagedVcpus'],
        pulumi.decodeInt,
      ),
      updatePolicies: pulumi.decodeOptional(
        map['updatePolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetComputeEnvironmentUpdatePolicy.fromMap,
        ),
      ),
    );
  }
}
