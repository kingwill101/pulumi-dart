// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_summary_group_finding_preference_set_finding_sole_tenant_finding_node_allocation_node.dart';

class const ReportSummaryGroupFindingPreferenceSetFindingSoleTenantFindingNodeAllocation({
  /// (Output)
  /// Count of assets allocated to these nodes
  final pulumi.Input<String?>? allocatedAssetCount,

  /// (Output)
  /// Count of this node type to be provisioned
  final pulumi.Input<String?>? nodeCount,

  /// (Output)
  /// A Sole Tenant node type.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      ReportSummaryGroupFindingPreferenceSetFindingSoleTenantFindingNodeAllocationNode
    >?
  >?
  nodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedAssetCount': ?allocatedAssetCount,
      'nodeCount': ?nodeCount,
      'nodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ReportSummaryGroupFindingPreferenceSetFindingSoleTenantFindingNodeAllocationNode
            >,
            List<Map<String, dynamic>>
          >(
            nodes,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryGroupFindingPreferenceSetFindingSoleTenantFindingNodeAllocationNode,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedAssetCount: pulumi.decodeOptionalInput(
        map['allocatedAssetCount'],
        pulumi.decodeString,
      ),
      nodeCount: pulumi.decodeOptionalInput(
        map['nodeCount'],
        pulumi.decodeString,
      ),
      nodes: pulumi.decodeOptionalInput(
        map['nodes'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummaryGroupFindingPreferenceSetFindingSoleTenantFindingNodeAllocationNode
              .fromMap,
        ),
      ),
    );
  }
}
