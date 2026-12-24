// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetKubernetesClusterNodePoolNode({
  /// The date and time when the node was created.
  required final pulumi.Input<String> createdAt,
  required final pulumi.Input<String> dropletId,

  /// A unique ID that can be used to identify and reference the node.
  required final pulumi.Input<String> id,

  /// The name of Kubernetes cluster.
  required final pulumi.Input<String> name,

  /// A string indicating the current status of the individual node.
  required final pulumi.Input<String> status,

  /// The date and time when the node was last updated.
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'dropletId': dropletId,
      'id': id,
      'name': name,
      'status': status,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      dropletId: pulumi.decodeInput(map['dropletId'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
