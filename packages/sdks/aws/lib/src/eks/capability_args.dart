// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capability_configuration.dart';
import 'capability_timeouts.dart';

/// {@template pulumi_eks_capability_capability_args_doc}
/// The set of arguments for Capability.
/// {@endtemplate}
/// {@macro pulumi_eks_capability_capability_args_doc}
class const CapabilityArgs({
  /// Name of the capability. Must be unique within the cluster.
  required final pulumi.Input<String> capabilityName,

  /// Name of the EKS cluster.
  required final pulumi.Input<String> clusterName,

  /// Configuration for the capability. See `configuration` below.
  final pulumi.Input<CapabilityConfiguration?>? configuration,

  /// Delete propagation policy for the capability. Valid values: `RETAIN`.
  required final pulumi.Input<String> deletePropagationPolicy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the IAM role to associate with the capability.
  required final pulumi.Input<String> roleArn,

  /// Key-value map of resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<CapabilityTimeouts?>? timeouts,

  /// Type of the capability. Valid values: `ACK`, `KRO`, `ARGOCD`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capabilityName': capabilityName,
      'clusterName': clusterName,
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            CapabilityConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'deletePropagationPolicy': deletePropagationPolicy,
      'region': ?region,
      'roleArn': roleArn,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            CapabilityTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capabilityName: pulumi.decodeInput(
        map['capabilityName'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        CapabilityConfiguration.fromMap,
      ),
      deletePropagationPolicy: pulumi.decodeInput(
        map['deletePropagationPolicy'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        CapabilityTimeouts.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
