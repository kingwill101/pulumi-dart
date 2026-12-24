// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_mixed_instances_policy_launch_template_launch_template_specification.dart';
import 'group_mixed_instances_policy_launch_template_override.dart';

class const GroupMixedInstancesPolicyLaunchTemplate({
  /// Override the instance launch template specification in the Launch Template.
  required final pulumi.Input<
    GroupMixedInstancesPolicyLaunchTemplateLaunchTemplateSpecification
  >
  launchTemplateSpecification,

  /// List of nested arguments provides the ability to specify multiple instance types. This will override the same parameter in the launch template. For on-demand instances, Auto Scaling considers the order of preference of instance types to launch based on the order specified in the overrides list. Defined below.
  final pulumi.Input<List<GroupMixedInstancesPolicyLaunchTemplateOverride>?>?
  overrides,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'launchTemplateSpecification':
          pulumi.Input.mapInputValue<
            GroupMixedInstancesPolicyLaunchTemplateLaunchTemplateSpecification,
            Map<String, dynamic>
          >(launchTemplateSpecification, (value) => value.toMap()),
      'overrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<GroupMixedInstancesPolicyLaunchTemplateOverride>,
            List<Map<String, dynamic>>
          >(
            overrides,
            (value) =>
                pulumi.Input.encodeList<
                  GroupMixedInstancesPolicyLaunchTemplateOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      launchTemplateSpecification: pulumi.decodeObjectInput(
        map['launchTemplateSpecification'],
        GroupMixedInstancesPolicyLaunchTemplateLaunchTemplateSpecification
            .fromMap,
      ),
      overrides: pulumi.decodeOptionalInput(
        map['overrides'],
        (value) => pulumi.decodeObjectList(
          value,
          GroupMixedInstancesPolicyLaunchTemplateOverride.fromMap,
        ),
      ),
    );
  }
}
