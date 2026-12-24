// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sole_tenant_node_type_response_migrationcenter_v1alpha1.dart';

/// Represents the assets allocated to a specific Sole-Tenant node type.
class const ReportSummarySoleTenantNodeAllocationResponseMigrationcenterV1alpha1({
  /// Count of assets allocated to these nodes
  required final pulumi.Input<String> allocatedAssetCount,

  /// Sole Tenant node type, e.g. "m3-node-128-3904"
  required final pulumi.Input<SoleTenantNodeTypeResponseMigrationcenterV1alpha1>
  node,

  /// Count of this node type to be provisioned
  required final pulumi.Input<String> nodeCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedAssetCount': allocatedAssetCount,
      'node':
          pulumi.Input.mapInputValue<
            SoleTenantNodeTypeResponseMigrationcenterV1alpha1,
            Map<String, dynamic>
          >(node, (value) => value.toMap()),
      'nodeCount': nodeCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedAssetCount: pulumi.decodeInput(
        map['allocatedAssetCount'],
        pulumi.decodeString,
      ),
      node: pulumi.decodeObjectInput(
        map['node'],
        SoleTenantNodeTypeResponseMigrationcenterV1alpha1.fromMap,
      ),
      nodeCount: pulumi.decodeInput(map['nodeCount'], pulumi.decodeString),
    );
  }
}
