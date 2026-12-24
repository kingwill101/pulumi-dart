// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'machine_series_response.dart';

/// Represents a data point tracking the count of assets allocated for a specific Machine Series.
class const ReportSummaryMachineSeriesAllocationResponse({
  /// Count of assets allocated to this machine series.
  required final pulumi.Input<String> allocatedAssetCount,

  /// The Machine Series (e.g. "E2", "N2")
  required final pulumi.Input<MachineSeriesResponse> machineSeries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedAssetCount': allocatedAssetCount,
      'machineSeries':
          pulumi.Input.mapInputValue<
            MachineSeriesResponse,
            Map<String, dynamic>
          >(machineSeries, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedAssetCount: pulumi.decodeInput(
        map['allocatedAssetCount'],
        pulumi.decodeString,
      ),
      machineSeries: pulumi.decodeObjectInput(
        map['machineSeries'],
        MachineSeriesResponse.fromMap,
      ),
    );
  }
}
