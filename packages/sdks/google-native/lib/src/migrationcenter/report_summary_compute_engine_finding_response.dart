// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_summary_machine_series_allocation_response.dart';

/// A set of findings that applies to assets destined for Compute Engine.
class const ReportSummaryComputeEngineFindingResponse({
  /// Count of assets which were allocated.
  required final pulumi.Input<String> allocatedAssetCount,

  /// Set of disk types allocated to assets.
  required final pulumi.Input<List<String>> allocatedDiskTypes,

  /// Set of regions in which the assets were allocated.
  required final pulumi.Input<List<String>> allocatedRegions,

  /// Distribution of assets based on the Machine Series.
  required final pulumi.Input<
    List<ReportSummaryMachineSeriesAllocationResponse>
  >
  machineSeriesAllocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedAssetCount': allocatedAssetCount,
      'allocatedDiskTypes': allocatedDiskTypes,
      'allocatedRegions': allocatedRegions,
      'machineSeriesAllocations':
          pulumi.Input.mapInputValue<
            List<ReportSummaryMachineSeriesAllocationResponse>,
            List<Map<String, dynamic>>
          >(
            machineSeriesAllocations,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryMachineSeriesAllocationResponse,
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
      allocatedDiskTypes: pulumi.decodeInput(
        map['allocatedDiskTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allocatedRegions: pulumi.decodeInput(
        map['allocatedRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      machineSeriesAllocations: pulumi.decodeInput(
        map['machineSeriesAllocations'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummaryMachineSeriesAllocationResponse.fromMap,
        ),
      ),
    );
  }
}
