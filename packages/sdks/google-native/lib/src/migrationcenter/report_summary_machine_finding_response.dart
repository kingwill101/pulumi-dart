// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_summary_machine_series_allocation_response_migrationcenter_v1alpha1.dart';

/// A set of findings that applies to assets of type Virtual/Physical Machine.
class const ReportSummaryMachineFindingResponse({
  /// Count of assets which were allocated.
  required final pulumi.Input<String> allocatedAssetCount,

  /// Set of disk types allocated to assets.
  required final pulumi.Input<List<String>> allocatedDiskTypes,

  /// Set of regions in which the assets were allocated.
  required final pulumi.Input<List<String>> allocatedRegions,

  /// Distribution of assets based on the Machine Series.
  required final pulumi.Input<
    List<ReportSummaryMachineSeriesAllocationResponseMigrationcenterV1alpha1>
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
            List<
              ReportSummaryMachineSeriesAllocationResponseMigrationcenterV1alpha1
            >,
            List<Map<String, dynamic>>
          >(
            machineSeriesAllocations,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryMachineSeriesAllocationResponseMigrationcenterV1alpha1,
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
          ReportSummaryMachineSeriesAllocationResponseMigrationcenterV1alpha1
              .fromMap,
        ),
      ),
    );
  }
}
