// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_summary_group_finding_preference_set_finding_compute_engine_finding_machine_series_allocation_machine_series.dart';

class const ReportSummaryGroupFindingPreferenceSetFindingComputeEngineFindingMachineSeriesAllocation({
  /// (Output)
  /// Count of assets allocated to these nodes
  final pulumi.Input<String?>? allocatedAssetCount,

  /// (Output)
  /// A machine series, for a target product
  /// (e.g. Compute Engine, Google Cloud VMware Engine).
  /// Structure is documented below.
  final pulumi.Input<
    List<
      ReportSummaryGroupFindingPreferenceSetFindingComputeEngineFindingMachineSeriesAllocationMachineSeries
    >?
  >?
  machineSeries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedAssetCount': ?allocatedAssetCount,
      'machineSeries':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ReportSummaryGroupFindingPreferenceSetFindingComputeEngineFindingMachineSeriesAllocationMachineSeries
            >,
            List<Map<String, dynamic>>
          >(
            machineSeries,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryGroupFindingPreferenceSetFindingComputeEngineFindingMachineSeriesAllocationMachineSeries,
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
      machineSeries: pulumi.decodeOptionalInput(
        map['machineSeries'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummaryGroupFindingPreferenceSetFindingComputeEngineFindingMachineSeriesAllocationMachineSeries
              .fromMap,
        ),
      ),
    );
  }
}
