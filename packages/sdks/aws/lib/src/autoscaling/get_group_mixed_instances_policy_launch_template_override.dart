// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_group_mixed_instances_policy_launch_template_override_instance_requirement.dart';
import 'get_group_mixed_instances_policy_launch_template_override_launch_template_specification.dart';

class const GetGroupMixedInstancesPolicyLaunchTemplateOverride({
  /// List of instance requirements objects.
  required final pulumi.Input<
    List<GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirement>
  >
  instanceRequirements,

  /// Overriding instance type.
  required final pulumi.Input<String> instanceType,

  /// List of overriding launch template specification objects.
  required final pulumi.Input<
    List<
      GetGroupMixedInstancesPolicyLaunchTemplateOverrideLaunchTemplateSpecification
    >
  >
  launchTemplateSpecifications,

  /// Number of capacity units, which gives the instance type a proportional weight to other instance types.
  required final pulumi.Input<String> weightedCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceRequirements':
          pulumi.Input.mapInputValue<
            List<
              GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirement
            >,
            List<Map<String, dynamic>>
          >(
            instanceRequirements,
            (value) =>
                pulumi.Input.encodeList<
                  GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceType': instanceType,
      'launchTemplateSpecifications':
          pulumi.Input.mapInputValue<
            List<
              GetGroupMixedInstancesPolicyLaunchTemplateOverrideLaunchTemplateSpecification
            >,
            List<Map<String, dynamic>>
          >(
            launchTemplateSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  GetGroupMixedInstancesPolicyLaunchTemplateOverrideLaunchTemplateSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'weightedCapacity': weightedCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceRequirements: pulumi.decodeInput(
        map['instanceRequirements'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirement
              .fromMap,
        ),
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      launchTemplateSpecifications: pulumi.decodeInput(
        map['launchTemplateSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGroupMixedInstancesPolicyLaunchTemplateOverrideLaunchTemplateSpecification
              .fromMap,
        ),
      ),
      weightedCapacity: pulumi.decodeInput(
        map['weightedCapacity'],
        pulumi.decodeString,
      ),
    );
  }
}
