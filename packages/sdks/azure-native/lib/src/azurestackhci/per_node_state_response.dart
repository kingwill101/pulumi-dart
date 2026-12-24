// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of Arc agent for a particular node in HCI Cluster.
class const PerNodeStateResponse({
  /// Fully qualified resource ID for the Arc agent of this node.
  required final pulumi.Input<String> arcInstance,

  /// The service principal id of the arc for server node
  required final pulumi.Input<String> arcNodeServicePrincipalObjectId,

  /// Name of the Node in HCI Cluster
  required final pulumi.Input<String> name,

  /// State of Arc agent in this node.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arcInstance': arcInstance,
      'arcNodeServicePrincipalObjectId': arcNodeServicePrincipalObjectId,
      'name': name,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arcInstance: pulumi.decodeInput(map['arcInstance'], pulumi.decodeString),
      arcNodeServicePrincipalObjectId: pulumi.decodeInput(
        map['arcNodeServicePrincipalObjectId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
