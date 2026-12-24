// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_mixed_instances_policy_launch_template_override_instance_requirements.dart';
import 'group_mixed_instances_policy_launch_template_override_launch_template_specification.dart';

class const GroupMixedInstancesPolicyLaunchTemplateOverride({
  /// Override the instance type in the Launch Template with instance types that satisfy the requirements.
  final pulumi.Input<
    GroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirements?
  >?
  instanceRequirements,

  /// Override the instance type in the Launch Template.
  final pulumi.Input<String?>? instanceType,

  /// Override the instance launch template specification in the Launch Template.
  final pulumi.Input<
    GroupMixedInstancesPolicyLaunchTemplateOverrideLaunchTemplateSpecification?
  >?
  launchTemplateSpecification,

  /// Number of capacity units, which gives the instance type a proportional weight to other instance types.
  final pulumi.Input<String?>? weightedCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceRequirements':
          ?pulumi.Input.mapOptionalInputValue<
            GroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirements,
            Map<String, dynamic>
          >(instanceRequirements, (value) => value.toMap()),
      'instanceType': ?instanceType,
      'launchTemplateSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            GroupMixedInstancesPolicyLaunchTemplateOverrideLaunchTemplateSpecification,
            Map<String, dynamic>
          >(launchTemplateSpecification, (value) => value.toMap()),
      'weightedCapacity': ?weightedCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceRequirements: pulumi.decodeOptionalObjectInput(
        map['instanceRequirements'],
        GroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirements
            .fromMap,
      ),
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      launchTemplateSpecification: pulumi.decodeOptionalObjectInput(
        map['launchTemplateSpecification'],
        GroupMixedInstancesPolicyLaunchTemplateOverrideLaunchTemplateSpecification
            .fromMap,
      ),
      weightedCapacity: pulumi.decodeOptionalInput(
        map['weightedCapacity'],
        pulumi.decodeString,
      ),
    );
  }
}
