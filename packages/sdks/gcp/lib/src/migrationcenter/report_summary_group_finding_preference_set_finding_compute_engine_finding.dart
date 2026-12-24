// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_summary_group_finding_preference_set_finding_compute_engine_finding_machine_series_allocation.dart';

class const ReportSummaryGroupFindingPreferenceSetFindingComputeEngineFinding({
  /// (Output)
  /// Count of assets allocated to these nodes
  final pulumi.Input<String?>? allocatedAssetCount,

  /// (Output)
  /// Set of disk types allocated to assets.
  final pulumi.Input<List<String>?>? allocatedDiskTypes,

  /// (Output)
  /// Set of regions in which the assets were allocated
  final pulumi.Input<List<String>?>? allocatedRegions,

  /// (Output)
  /// Distribution of assets based on the Machine Series.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      ReportSummaryGroupFindingPreferenceSetFindingComputeEngineFindingMachineSeriesAllocation
    >?
  >?
  machineSeriesAllocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedAssetCount': ?allocatedAssetCount,
      'allocatedDiskTypes': ?allocatedDiskTypes,
      'allocatedRegions': ?allocatedRegions,
      'machineSeriesAllocations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ReportSummaryGroupFindingPreferenceSetFindingComputeEngineFindingMachineSeriesAllocation
            >,
            List<Map<String, dynamic>>
          >(
            machineSeriesAllocations,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryGroupFindingPreferenceSetFindingComputeEngineFindingMachineSeriesAllocation,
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
      allocatedDiskTypes: pulumi.decodeOptionalInput(
        map['allocatedDiskTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allocatedRegions: pulumi.decodeOptionalInput(
        map['allocatedRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      machineSeriesAllocations: pulumi.decodeOptionalInput(
        map['machineSeriesAllocations'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummaryGroupFindingPreferenceSetFindingComputeEngineFindingMachineSeriesAllocation
              .fromMap,
        ),
      ),
    );
  }
}
