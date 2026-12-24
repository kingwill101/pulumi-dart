// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_group_mixed_instances_policy_launch_template_launch_template_specification.dart';
import 'get_group_mixed_instances_policy_launch_template_override.dart';

class const GetGroupMixedInstancesPolicyLaunchTemplate({
  /// List of overriding launch template specification objects.
  required final pulumi.Input<
    List<GetGroupMixedInstancesPolicyLaunchTemplateLaunchTemplateSpecification>
  >
  launchTemplateSpecifications,

  /// List of properties overriding the same properties in the launch template.
  required final pulumi.Input<
    List<GetGroupMixedInstancesPolicyLaunchTemplateOverride>
  >
  overrides,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'launchTemplateSpecifications':
          pulumi.Input.mapInputValue<
            List<
              GetGroupMixedInstancesPolicyLaunchTemplateLaunchTemplateSpecification
            >,
            List<Map<String, dynamic>>
          >(
            launchTemplateSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  GetGroupMixedInstancesPolicyLaunchTemplateLaunchTemplateSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'overrides':
          pulumi.Input.mapInputValue<
            List<GetGroupMixedInstancesPolicyLaunchTemplateOverride>,
            List<Map<String, dynamic>>
          >(
            overrides,
            (value) =>
                pulumi.Input.encodeList<
                  GetGroupMixedInstancesPolicyLaunchTemplateOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      launchTemplateSpecifications: pulumi.decodeInput(
        map['launchTemplateSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGroupMixedInstancesPolicyLaunchTemplateLaunchTemplateSpecification
              .fromMap,
        ),
      ),
      overrides: pulumi.decodeInput(
        map['overrides'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGroupMixedInstancesPolicyLaunchTemplateOverride.fromMap,
        ),
      ),
    );
  }
}
