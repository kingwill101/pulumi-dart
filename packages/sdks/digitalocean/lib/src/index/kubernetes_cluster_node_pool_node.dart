// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KubernetesClusterNodePoolNode({
  /// The date and time when the node was created.
  final pulumi.Input<String?>? createdAt,

  /// The id of the node's droplet
  final pulumi.Input<String?>? dropletId,

  /// A unique ID that can be used to identify and reference the node.
  final pulumi.Input<String?>? id,

  /// A name for the Kubernetes cluster.
  final pulumi.Input<String?>? name,

  /// A string indicating the current status of the individual node.
  final pulumi.Input<String?>? status,

  /// The date and time when the node was last updated.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'dropletId': ?dropletId,
      'id': ?id,
      'name': ?name,
      'status': ?status,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      dropletId: pulumi.decodeOptionalInput(
        map['dropletId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
