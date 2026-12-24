// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_cws_tenant_structure_node_filter.dart';

/// {@template pulumi_index_get_zero_trust_cws_tenant_structure_node_get_zero_trust_cws_tenant_structure_node_args_doc}
/// Arguments for getZeroTrustCwsTenantStructureNode.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_cws_tenant_structure_node_get_zero_trust_cws_tenant_structure_node_args_doc}
class const GetZeroTrustCwsTenantStructureNodeArgs({
  /// Cloudflare account ID (32-character hexadecimal string)
  required final pulumi.Input<String> accountId,
  final pulumi.Input<GetZeroTrustCwsTenantStructureNodeFilter?>? filter,

  /// ID of the node to retrieve
  final pulumi.Input<String?>? nodeId,

  /// ID of the parent tenant structure
  required final pulumi.Input<String> structureId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetZeroTrustCwsTenantStructureNodeFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'nodeId': ?nodeId,
      'structureId': structureId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetZeroTrustCwsTenantStructureNodeFilter.fromMap,
      ),
      nodeId: pulumi.decodeOptionalInput(map['nodeId'], pulumi.decodeString),
      structureId: pulumi.decodeInput(map['structureId'], pulumi.decodeString),
    );
  }
}
