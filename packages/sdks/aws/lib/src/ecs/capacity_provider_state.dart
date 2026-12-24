// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capacity_provider_auto_scaling_group_provider.dart';
import 'capacity_provider_managed_instances_provider.dart';

/// Input properties used for looking up and filtering CapacityProvider resources.
class const CapacityProviderState({
  /// ARN that identifies the capacity provider.
  final pulumi.Input<String?>? arn,

  /// Configuration block for the provider for the ECS Auto Scaling group. Detailed below. Exactly one of `autoScalingGroupProvider` or `managedInstancesProvider` must be specified.
  final pulumi.Input<CapacityProviderAutoScalingGroupProvider?>?
  autoScalingGroupProvider,

  /// Name of the ECS cluster. Required when using `managedInstancesProvider`. Must not be set when using `autoScalingGroupProvider`.
  final pulumi.Input<String?>? cluster,

  /// Configuration block for the managed instances provider. Detailed below. Exactly one of `autoScalingGroupProvider` or `managedInstancesProvider` must be specified.
  final pulumi.Input<CapacityProviderManagedInstancesProvider?>?
  managedInstancesProvider,

  /// Name of the capacity provider.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'autoScalingGroupProvider':
          ?pulumi.Input.mapOptionalInputValue<
            CapacityProviderAutoScalingGroupProvider,
            Map<String, dynamic>
          >(autoScalingGroupProvider, (value) => value.toMap()),
      'cluster': ?cluster,
      'managedInstancesProvider':
          ?pulumi.Input.mapOptionalInputValue<
            CapacityProviderManagedInstancesProvider,
            Map<String, dynamic>
          >(managedInstancesProvider, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      autoScalingGroupProvider: pulumi.decodeOptionalObjectInput(
        map['autoScalingGroupProvider'],
        CapacityProviderAutoScalingGroupProvider.fromMap,
      ),
      cluster: pulumi.decodeOptionalInput(map['cluster'], pulumi.decodeString),
      managedInstancesProvider: pulumi.decodeOptionalObjectInput(
        map['managedInstancesProvider'],
        CapacityProviderManagedInstancesProvider.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
