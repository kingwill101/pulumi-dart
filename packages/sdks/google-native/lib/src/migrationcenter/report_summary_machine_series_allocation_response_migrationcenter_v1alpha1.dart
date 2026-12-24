// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'machine_series_response_migrationcenter_v1alpha1.dart';

/// Represents a data point tracking the count of assets allocated for a specific Machine Series.
class const ReportSummaryMachineSeriesAllocationResponseMigrationcenterV1alpha1({
  /// Count of assets allocated to this machine series.
  required final pulumi.Input<String> allocatedAssetCount,

  /// The Machine Series (e.g. "E2", "N2")
  required final pulumi.Input<MachineSeriesResponseMigrationcenterV1alpha1>
  machineSeries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedAssetCount': allocatedAssetCount,
      'machineSeries':
          pulumi.Input.mapInputValue<
            MachineSeriesResponseMigrationcenterV1alpha1,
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
        MachineSeriesResponseMigrationcenterV1alpha1.fromMap,
      ),
    );
  }
}
