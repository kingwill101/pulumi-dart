// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_summary_vmware_node_allocation_response.dart';

/// A set of findings that applies to assets destined for VMWare Engine.
class const ReportSummaryVMWareEngineFindingResponse({
  /// Count of assets which are allocated
  required final pulumi.Input<String> allocatedAssetCount,

  /// Set of regions in which the assets were allocated
  required final pulumi.Input<List<String>> allocatedRegions,

  /// Set of per-nodetype allocation records
  required final pulumi.Input<List<ReportSummaryVMWareNodeAllocationResponse>>
  nodeAllocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedAssetCount': allocatedAssetCount,
      'allocatedRegions': allocatedRegions,
      'nodeAllocations':
          pulumi.Input.mapInputValue<
            List<ReportSummaryVMWareNodeAllocationResponse>,
            List<Map<String, dynamic>>
          >(
            nodeAllocations,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryVMWareNodeAllocationResponse,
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
          ReportSummaryVMWareNodeAllocationResponse.fromMap,
        ),
      ),
    );
  }
}
