// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compute_environment_compute_resources.dart';
import 'compute_environment_eks_configuration.dart';
import 'compute_environment_update_policy.dart';

/// {@template pulumi_batch_compute_environment_compute_environment_args_doc}
/// The set of arguments for ComputeEnvironment.
/// {@endtemplate}
/// {@macro pulumi_batch_compute_environment_compute_environment_args_doc}
class const ComputeEnvironmentArgs({
  /// Details of the compute resources managed by the compute environment. This parameter is required for managed compute environments. See details below.
  final pulumi.Input<ComputeEnvironmentComputeResources?>? computeResources,

  /// Details for the Amazon EKS cluster that supports the compute environment. See details below.
  final pulumi.Input<ComputeEnvironmentEksConfiguration?>? eksConfiguration,

  /// Name for your compute environment. Up to 128 letters (uppercase and lowercase), numbers, and underscores are allowed. If omitted, the provider will assign a random, unique name.
  final pulumi.Input<String?>? name,

  /// Creates a unique compute environment name beginning with the specified prefix. Conflicts with `name`.
  final pulumi.Input<String?>? namePrefix,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Full ARN of the IAM role that allows AWS Batch to make calls to other AWS services on your behalf.
  final pulumi.Input<String?>? serviceRole,

  /// State of the compute environment. If the state is `ENABLED`, then the compute environment accepts jobs from a queue and can scale out automatically based on queues. Valid items are `ENABLED` or `DISABLED`. Defaults to `ENABLED`.
  final pulumi.Input<String?>? state,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Type of the compute environment. Valid items are `MANAGED` or `UNMANAGED`.
  required final pulumi.Input<String> type,

  /// Number of vCPUs for an unmanaged compute environment. This parameter is only used for fair-share scheduling to ensure that each compute environment has the correct number of vCPUs when it is used in a fair-share job queue. Only valid when `type` is `UNMANAGED`.
  final pulumi.Input<int?>? unmanagedVcpus,

  /// Infrastructure update policy for the compute environment. See details below.
  final pulumi.Input<ComputeEnvironmentUpdatePolicy?>? updatePolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeResources':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeEnvironmentComputeResources,
            Map<String, dynamic>
          >(computeResources, (value) => value.toMap()),
      'eksConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeEnvironmentEksConfiguration,
            Map<String, dynamic>
          >(eksConfiguration, (value) => value.toMap()),
      'name': ?name,
      'namePrefix': ?namePrefix,
      'region': ?region,
      'serviceRole': ?serviceRole,
      'state': ?state,
      'tags': ?tags,
      'type': type,
      'unmanagedVcpus': ?unmanagedVcpus,
      'updatePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeEnvironmentUpdatePolicy,
            Map<String, dynamic>
          >(updatePolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeResources: pulumi.decodeOptionalObjectInput(
        map['computeResources'],
        ComputeEnvironmentComputeResources.fromMap,
      ),
      eksConfiguration: pulumi.decodeOptionalObjectInput(
        map['eksConfiguration'],
        ComputeEnvironmentEksConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceRole: pulumi.decodeOptionalInput(
        map['serviceRole'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      unmanagedVcpus: pulumi.decodeOptionalInput(
        map['unmanagedVcpus'],
        pulumi.decodeInt,
      ),
      updatePolicy: pulumi.decodeOptionalObjectInput(
        map['updatePolicy'],
        ComputeEnvironmentUpdatePolicy.fromMap,
      ),
    );
  }
}
