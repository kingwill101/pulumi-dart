// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_summary_vmware_node_response_2.dart';

/// Represents assets allocated to a specific VMWare Node type.
class const ReportSummaryVmwareNodeAllocationResponse({
  /// Count of assets allocated to these nodes
  required final pulumi.Input<String> allocatedAssetCount,

  /// Count of this node type to be provisioned
  required final pulumi.Input<String> nodeCount,

  /// VMWare node type, e.g. "ve1-standard-72"
  required final pulumi.Input<ReportSummaryVmwareNodeResponse> vmwareNode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedAssetCount': allocatedAssetCount,
      'nodeCount': nodeCount,
      'vmwareNode':
          pulumi.Input.mapInputValue<
            ReportSummaryVmwareNodeResponse,
            Map<String, dynamic>
          >(vmwareNode, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedAssetCount: pulumi.decodeInput(
        map['allocatedAssetCount'],
        pulumi.decodeString,
      ),
      nodeCount: pulumi.decodeInput(map['nodeCount'], pulumi.decodeString),
      vmwareNode: pulumi.decodeObjectInput(
        map['vmwareNode'],
        ReportSummaryVmwareNodeResponse.fromMap,
      ),
    );
  }
}
