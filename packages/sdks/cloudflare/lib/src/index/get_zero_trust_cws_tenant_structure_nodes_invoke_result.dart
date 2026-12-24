// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_cws_tenant_structure_nodes_result.dart';

/// Result data returned by getZeroTrustCwsTenantStructureNodes.
class const GetZeroTrustCwsTenantStructureNodesInvokeResult({
  /// Cloudflare account ID (32-character hexadecimal string)
  final String? accountId,

  /// Sort direction (default: asc)
  /// Available values: "asc", "desc".
  final String? direction,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// Filter by node name (case-insensitive substring match)
  final String? name,

  /// Filter by exact cloud-native identifier
  final String? nativeId,

  /// Filter by exact node kind
  final String? nodeKind,

  /// Field to order results by (default: created*at)
  /// Available values: "name", "created*at", "updatedAt".
  final String? order,

  /// Filter by exact parent native ID
  final String? parent,

  /// The items returned by the data source
  final List<GetZeroTrustCwsTenantStructureNodesResult>? results,

  /// ID of the parent tenant structure
  final String? structureId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'direction': ?direction,
      'maxItems': ?maxItems,
      'name': ?name,
      'nativeId': ?nativeId,
      'nodeKind': ?nodeKind,
      'order': ?order,
      'parent': ?parent,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustCwsTenantStructureNodesResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'structureId': ?structureId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nativeId: pulumi.decodeOptional(map['nativeId'], pulumi.decodeString),
      nodeKind: pulumi.decodeOptional(map['nodeKind'], pulumi.decodeString),
      order: pulumi.decodeOptional(map['order'], pulumi.decodeString),
      parent: pulumi.decodeOptional(map['parent'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustCwsTenantStructureNodesResult.fromMap,
        ),
      ),
      structureId: pulumi.decodeOptional(
        map['structureId'],
        pulumi.decodeString,
      ),
    );
  }
}
