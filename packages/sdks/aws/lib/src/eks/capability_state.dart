// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capability_configuration.dart';
import 'capability_timeouts.dart';

/// Input properties used for looking up and filtering Capability resources.
class const CapabilityState({
  /// ARN of the capability.
  final pulumi.Input<String?>? arn,

  /// Name of the capability. Must be unique within the cluster.
  final pulumi.Input<String?>? capabilityName,

  /// Name of the EKS cluster.
  final pulumi.Input<String?>? clusterName,

  /// Configuration for the capability. See `configuration` below.
  final pulumi.Input<CapabilityConfiguration?>? configuration,

  /// Delete propagation policy for the capability. Valid values: `RETAIN`.
  final pulumi.Input<String?>? deletePropagationPolicy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the IAM role to associate with the capability.
  final pulumi.Input<String?>? roleArn,

  /// Key-value map of resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<CapabilityTimeouts?>? timeouts,

  /// Type of the capability. Valid values: `ACK`, `KRO`, `ARGOCD`.
  final pulumi.Input<String?>? type,

  /// Version of the capability.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'capabilityName': ?capabilityName,
      'clusterName': ?clusterName,
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            CapabilityConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'deletePropagationPolicy': ?deletePropagationPolicy,
      'region': ?region,
      'roleArn': ?roleArn,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            CapabilityTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      capabilityName: pulumi.decodeOptionalInput(
        map['capabilityName'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        CapabilityConfiguration.fromMap,
      ),
      deletePropagationPolicy: pulumi.decodeOptionalInput(
        map['deletePropagationPolicy'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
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
        CapabilityTimeouts.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
