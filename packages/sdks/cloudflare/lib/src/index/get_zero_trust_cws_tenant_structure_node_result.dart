// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_cws_tenant_structure_node_filter.dart';

/// Result data returned by getZeroTrustCwsTenantStructureNode.
class const GetZeroTrustCwsTenantStructureNodeResult({
  /// Cloudflare account ID (32-character hexadecimal string)
  final String? accountId,
  final String? createdAt,
  final GetZeroTrustCwsTenantStructureNodeFilter? filter,

  /// ID of the node to retrieve
  final String? id,

  /// Display name (e.g. an OU or account name), mutable. Optional; empty by default.
  final String? name,

  /// Cloud-native identifier of this node, unique within the structure; the parent-reference target. Shape depends on the structure's application. Immutable after create.
  final String? nativeId,

  /// ID of the node to retrieve
  final String? nodeId,

  /// Position in the tree. Legal values depend on the structure's application (aws: root/ou/account; cloudflare: org/account/zone). At most one root per structure. Immutable after create.
  final String? nodeKind,

  /// Native ID of this node's parent. Required for non-root nodes and omitted for the root. The parent must be in the same structure and able to contain this node kind.
  final String? parent,

  /// ID of the parent tenant structure
  final String? structureId,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'name': ?name,
      'nativeId': ?nativeId,
      'nodeId': ?nodeId,
      'nodeKind': ?nodeKind,
      'parent': ?parent,
      'structureId': ?structureId,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZeroTrustCwsTenantStructureNodeFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nativeId: pulumi.decodeOptional(map['nativeId'], pulumi.decodeString),
      nodeId: pulumi.decodeOptional(map['nodeId'], pulumi.decodeString),
      nodeKind: pulumi.decodeOptional(map['nodeKind'], pulumi.decodeString),
      parent: pulumi.decodeOptional(map['parent'], pulumi.decodeString),
      structureId: pulumi.decodeOptional(
        map['structureId'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
