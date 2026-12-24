// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_node_group_resource_autoscaling_group.dart';

class const GetNodeGroupResource({
  /// List of objects containing information about Auto Scaling groups.
  required final pulumi.Input<List<GetNodeGroupResourceAutoscalingGroup>>
  autoscalingGroups,

  /// Identifier of the remote access EC2 Security Group.
  required final pulumi.Input<String> remoteAccessSecurityGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingGroups':
          pulumi.Input.mapInputValue<
            List<GetNodeGroupResourceAutoscalingGroup>,
            List<Map<String, dynamic>>
          >(
            autoscalingGroups,
            (value) =>
                pulumi.Input.encodeList<
                  GetNodeGroupResourceAutoscalingGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'remoteAccessSecurityGroupId': remoteAccessSecurityGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingGroups: pulumi.decodeInput(
        map['autoscalingGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNodeGroupResourceAutoscalingGroup.fromMap,
        ),
      ),
      remoteAccessSecurityGroupId: pulumi.decodeInput(
        map['remoteAccessSecurityGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
