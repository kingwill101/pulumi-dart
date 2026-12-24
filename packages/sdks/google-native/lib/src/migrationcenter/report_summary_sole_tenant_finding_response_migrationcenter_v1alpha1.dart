// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_summary_sole_tenant_node_allocation_response_migrationcenter_v1alpha1.dart';

/// A set of findings that applies to assets destined for Sole-Tenant nodes.
class const ReportSummarySoleTenantFindingResponseMigrationcenterV1alpha1({
  /// Count of assets which are allocated
  required final pulumi.Input<String> allocatedAssetCount,

  /// Set of regions in which the assets are allocated
  required final pulumi.Input<List<String>> allocatedRegions,

  /// Set of per-nodetype allocation records
  required final pulumi.Input<
    List<ReportSummarySoleTenantNodeAllocationResponseMigrationcenterV1alpha1>
  >
  nodeAllocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedAssetCount': allocatedAssetCount,
      'allocatedRegions': allocatedRegions,
      'nodeAllocations':
          pulumi.Input.mapInputValue<
            List<
              ReportSummarySoleTenantNodeAllocationResponseMigrationcenterV1alpha1
            >,
            List<Map<String, dynamic>>
          >(
            nodeAllocations,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummarySoleTenantNodeAllocationResponseMigrationcenterV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedAssetCount: pulumi.decodeInput(
        map['allocatedAssetCount'],
        pulumi.decodeString,
      ),
      allocatedRegions: pulumi.decodeInput(
        map['allocatedRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      nodeAllocations: pulumi.decodeInput(
        map['nodeAllocations'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummarySoleTenantNodeAllocationResponseMigrationcenterV1alpha1
              .fromMap,
        ),
      ),
    );
  }
}
