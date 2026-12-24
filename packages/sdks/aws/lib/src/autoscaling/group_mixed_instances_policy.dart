// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_mixed_instances_policy_instances_distribution.dart';
import 'group_mixed_instances_policy_launch_template.dart';

class const GroupMixedInstancesPolicy({
  /// Nested argument containing settings on how to mix on-demand and Spot instances in the Auto Scaling group. Defined below.
  final pulumi.Input<GroupMixedInstancesPolicyInstancesDistribution?>?
  instancesDistribution,

  /// Nested argument containing launch template settings along with the overrides to specify multiple instance types and weights. Defined below.
  required final pulumi.Input<GroupMixedInstancesPolicyLaunchTemplate>
  launchTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instancesDistribution':
          ?pulumi.Input.mapOptionalInputValue<
            GroupMixedInstancesPolicyInstancesDistribution,
            Map<String, dynamic>
          >(instancesDistribution, (value) => value.toMap()),
      'launchTemplate':
          pulumi.Input.mapInputValue<
            GroupMixedInstancesPolicyLaunchTemplate,
            Map<String, dynamic>
          >(launchTemplate, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instancesDistribution: pulumi.decodeOptionalObjectInput(
        map['instancesDistribution'],
        GroupMixedInstancesPolicyInstancesDistribution.fromMap,
      ),
      launchTemplate: pulumi.decodeObjectInput(
        map['launchTemplate'],
        GroupMixedInstancesPolicyLaunchTemplate.fromMap,
      ),
    );
  }
}
