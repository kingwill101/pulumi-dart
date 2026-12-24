// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkflowTemplatePlacementManagedClusterConfigGceClusterConfigNodeGroupAffinity({
  /// Required. The URI of a sole-tenant /zones/us-central1-a/nodeGroups/node-group-1` * `node-group-1`
  required final pulumi.Input<String> nodeGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nodeGroup': nodeGroup};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeGroup: pulumi.decodeInput(map['nodeGroup'], pulumi.decodeString),
    );
  }
}
