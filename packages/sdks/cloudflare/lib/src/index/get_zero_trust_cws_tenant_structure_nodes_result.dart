// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustCwsTenantStructureNodesResult({
  required final pulumi.Input<String> createdAt,

  /// Server-assigned UUID
  required final pulumi.Input<String> id,

  /// Display name (e.g. an OU or account name), mutable. Optional; empty by default.
  required final pulumi.Input<String> name,

  /// Cloud-native identifier of this node, unique within the structure; the parent-reference target. Shape depends on the structure's application. Immutable after create.
  required final pulumi.Input<String> nativeId,

  /// Position in the tree. Legal values depend on the structure's application (aws: root/ou/account; cloudflare: org/account/zone). At most one root per structure. Immutable after create.
  required final pulumi.Input<String> nodeKind,

  /// Native ID of this node's parent. Required for non-root nodes and omitted for the root. The parent must be in the same structure and able to contain this node kind.
  required final pulumi.Input<String> parent,
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'id': id,
      'name': name,
      'nativeId': nativeId,
      'nodeKind': nodeKind,
      'parent': parent,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nativeId: pulumi.decodeInput(map['nativeId'], pulumi.decodeString),
      nodeKind: pulumi.decodeInput(map['nodeKind'], pulumi.decodeString),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
