// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_group_resource_autoscaling_group.dart';

class const NodeGroupResource({
  /// List of objects containing information about Auto Scaling groups.
  final pulumi.Input<List<NodeGroupResourceAutoscalingGroup>?>?
  autoscalingGroups,

  /// Identifier of the remote access EC2 Security Group.
  final pulumi.Input<String?>? remoteAccessSecurityGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<NodeGroupResourceAutoscalingGroup>,
            List<Map<String, dynamic>>
          >(
            autoscalingGroups,
            (value) =>
                pulumi.Input.encodeList<
                  NodeGroupResourceAutoscalingGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'remoteAccessSecurityGroupId': ?remoteAccessSecurityGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingGroups: pulumi.decodeOptionalInput(
        map['autoscalingGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          NodeGroupResourceAutoscalingGroup.fromMap,
        ),
      ),
      remoteAccessSecurityGroupId: pulumi.decodeOptionalInput(
        map['remoteAccessSecurityGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
