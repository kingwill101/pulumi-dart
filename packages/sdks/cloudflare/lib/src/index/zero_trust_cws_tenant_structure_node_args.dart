// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_cws_tenant_structure_node_zero_trust_cws_tenant_structure_node_args_doc}
/// The set of arguments for ZeroTrustCwsTenantStructureNode.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_cws_tenant_structure_node_zero_trust_cws_tenant_structure_node_args_doc}
class const ZeroTrustCwsTenantStructureNodeArgs({
  /// Cloudflare account ID (32-character hexadecimal string)
  required final pulumi.Input<String> accountId,

  /// Display name (e.g. an OU or account name), mutable. Optional; empty by default.
  final pulumi.Input<String?>? name,

  /// Cloud-native identifier of this node, unique within the structure; the parent-reference target. Shape depends on the structure's application. Immutable after create.
  required final pulumi.Input<String> nativeId,

  /// Position in the tree. Legal values depend on the structure's application (aws: root/ou/account; cloudflare: org/account/zone). At most one root per structure. Immutable after create.
  required final pulumi.Input<String> nodeKind,

  /// Native ID of this node's parent. Required for non-root nodes and omitted for the root. The parent must be in the same structure and able to contain this node kind.
  final pulumi.Input<String?>? parent,

  /// ID of the parent tenant structure
  required final pulumi.Input<String> structureId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'name': ?name,
      'nativeId': nativeId,
      'nodeKind': nodeKind,
      'parent': ?parent,
      'structureId': structureId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nativeId: pulumi.decodeInput(map['nativeId'], pulumi.decodeString),
      nodeKind: pulumi.decodeInput(map['nodeKind'], pulumi.decodeString),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
      structureId: pulumi.decodeInput(map['structureId'], pulumi.decodeString),
    );
  }
}
