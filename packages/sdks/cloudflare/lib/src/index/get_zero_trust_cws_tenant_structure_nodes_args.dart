// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_cws_tenant_structure_nodes_get_zero_trust_cws_tenant_structure_nodes_args_doc}
/// Arguments for getZeroTrustCwsTenantStructureNodes.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_cws_tenant_structure_nodes_get_zero_trust_cws_tenant_structure_nodes_args_doc}
class const GetZeroTrustCwsTenantStructureNodesArgs({
  /// Cloudflare account ID (32-character hexadecimal string)
  required final pulumi.Input<String> accountId,

  /// Sort direction (default: asc)
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Filter by node name (case-insensitive substring match)
  final pulumi.Input<String?>? name,

  /// Filter by exact cloud-native identifier
  final pulumi.Input<String?>? nativeId,

  /// Filter by exact node kind
  final pulumi.Input<String?>? nodeKind,

  /// Field to order results by (default: created*at)
  /// Available values: "name", "created*at", "updatedAt".
  final pulumi.Input<String?>? order,

  /// Filter by exact parent native ID
  final pulumi.Input<String?>? parent,

  /// ID of the parent tenant structure
  required final pulumi.Input<String> structureId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'direction': ?direction,
      'maxItems': ?maxItems,
      'name': ?name,
      'nativeId': ?nativeId,
      'nodeKind': ?nodeKind,
      'order': ?order,
      'parent': ?parent,
      'structureId': structureId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nativeId: pulumi.decodeOptionalInput(
        map['nativeId'],
        pulumi.decodeString,
      ),
      nodeKind: pulumi.decodeOptionalInput(
        map['nodeKind'],
        pulumi.decodeString,
      ),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
      structureId: pulumi.decodeInput(map['structureId'], pulumi.decodeString),
    );
  }
}
