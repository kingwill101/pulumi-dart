// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_summary_group_finding_preference_set_finding_vmware_engine_finding_node_allocation.dart';

class const ReportSummaryGroupFindingPreferenceSetFindingVmwareEngineFinding({
  /// (Output)
  /// Count of assets allocated to these nodes
  final pulumi.Input<String?>? allocatedAssetCount,

  /// (Output)
  /// Set of regions in which the assets were allocated
  final pulumi.Input<List<String>?>? allocatedRegions,

  /// (Output)
  /// Set of per-nodetype allocation records
  /// Structure is documented below.
  final pulumi.Input<
    List<
      ReportSummaryGroupFindingPreferenceSetFindingVmwareEngineFindingNodeAllocation
    >?
  >?
  nodeAllocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedAssetCount': ?allocatedAssetCount,
      'allocatedRegions': ?allocatedRegions,
      'nodeAllocations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ReportSummaryGroupFindingPreferenceSetFindingVmwareEngineFindingNodeAllocation
            >,
            List<Map<String, dynamic>>
          >(
            nodeAllocations,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryGroupFindingPreferenceSetFindingVmwareEngineFindingNodeAllocation,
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
      allocatedRegions: pulumi.decodeOptionalInput(
        map['allocatedRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      nodeAllocations: pulumi.decodeOptionalInput(
        map['nodeAllocations'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummaryGroupFindingPreferenceSetFindingVmwareEngineFindingNodeAllocation
              .fromMap,
        ),
      ),
    );
  }
}
