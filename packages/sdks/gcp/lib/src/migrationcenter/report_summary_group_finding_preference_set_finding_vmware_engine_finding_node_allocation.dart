// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_summary_group_finding_preference_set_finding_vmware_engine_finding_node_allocation_vmware_node.dart';

class const ReportSummaryGroupFindingPreferenceSetFindingVmwareEngineFindingNodeAllocation({
  /// (Output)
  /// Count of assets allocated to these nodes
  final pulumi.Input<String?>? allocatedAssetCount,

  /// (Output)
  /// Count of this node type to be provisioned
  final pulumi.Input<String?>? nodeCount,

  /// (Output)
  /// A VMWare Engine Node
  /// Structure is documented below.
  final pulumi.Input<
    List<
      ReportSummaryGroupFindingPreferenceSetFindingVmwareEngineFindingNodeAllocationVmwareNode
    >?
  >?
  vmwareNodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedAssetCount': ?allocatedAssetCount,
      'nodeCount': ?nodeCount,
      'vmwareNodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ReportSummaryGroupFindingPreferenceSetFindingVmwareEngineFindingNodeAllocationVmwareNode
            >,
            List<Map<String, dynamic>>
          >(
            vmwareNodes,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryGroupFindingPreferenceSetFindingVmwareEngineFindingNodeAllocationVmwareNode,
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
      vmwareNodes: pulumi.decodeOptionalInput(
        map['vmwareNodes'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummaryGroupFindingPreferenceSetFindingVmwareEngineFindingNodeAllocationVmwareNode
              .fromMap,
        ),
      ),
    );
  }
}
