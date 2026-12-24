// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_group_response.dart';

/// Node group identification and configuration information.
class const AuxiliaryNodeGroupResponse({
  /// Node group configuration.
  required final pulumi.Input<NodeGroupResponse> nodeGroup,

  /// Optional. A node group ID. Generated if not specified.The ID must contain only letters (a-z, A-Z), numbers (0-9), underscores (_), and hyphens (-). Cannot begin or end with underscore or hyphen. Must consist of from 3 to 33 characters.
  required final pulumi.Input<String> nodeGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeGroup':
          pulumi.Input.mapInputValue<NodeGroupResponse, Map<String, dynamic>>(
            nodeGroup,
            (value) => value.toMap(),
          ),
      'nodeGroupId': nodeGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeGroup: pulumi.decodeObjectInput(
        map['nodeGroup'],
        NodeGroupResponse.fromMap,
      ),
      nodeGroupId: pulumi.decodeInput(map['nodeGroupId'], pulumi.decodeString),
    );
  }
}
