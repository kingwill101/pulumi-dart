// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ZeroTrustCwsTenantStructureNode resources.
class const ZeroTrustCwsTenantStructureNodeState({
  /// Cloudflare account ID (32-character hexadecimal string)
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? createdAt,

  /// Display name (e.g. an OU or account name), mutable. Optional; empty by default.
  final pulumi.Input<String?>? name,

  /// Cloud-native identifier of this node, unique within the structure; the parent-reference target. Shape depends on the structure's application. Immutable after create.
  final pulumi.Input<String?>? nativeId,

  /// Position in the tree. Legal values depend on the structure's application (aws: root/ou/account; cloudflare: org/account/zone). At most one root per structure. Immutable after create.
  final pulumi.Input<String?>? nodeKind,

  /// Native ID of this node's parent. Required for non-root nodes and omitted for the root. The parent must be in the same structure and able to contain this node kind.
  final pulumi.Input<String?>? parent,

  /// ID of the parent tenant structure
  final pulumi.Input<String?>? structureId,
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'name': ?name,
      'nativeId': ?nativeId,
      'nodeKind': ?nodeKind,
      'parent': ?parent,
      'structureId': ?structureId,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nativeId: pulumi.decodeOptionalInput(
        map['nativeId'],
        pulumi.decodeString,
      ),
      nodeKind: pulumi.decodeOptionalInput(
        map['nodeKind'],
        pulumi.decodeString,
      ),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
      structureId: pulumi.decodeOptionalInput(
        map['structureId'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
