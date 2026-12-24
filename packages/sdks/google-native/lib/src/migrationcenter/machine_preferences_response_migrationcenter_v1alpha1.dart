// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'machine_series_response_migrationcenter_v1alpha1.dart';

/// The type of machines to consider when calculating virtual machine migration insights and recommendations. Not all machine types are available in all zones and regions.
class const MachinePreferencesResponseMigrationcenterV1alpha1({
  /// Compute Engine machine series to consider for insights and recommendations. If empty, no restriction is applied on the machine series.
  required final pulumi.Input<
    List<MachineSeriesResponseMigrationcenterV1alpha1>
  >
  allowedMachineSeries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedMachineSeries':
          pulumi.Input.mapInputValue<
            List<MachineSeriesResponseMigrationcenterV1alpha1>,
            List<Map<String, dynamic>>
          >(
            allowedMachineSeries,
            (value) =>
                pulumi.Input.encodeList<
                  MachineSeriesResponseMigrationcenterV1alpha1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedMachineSeries: pulumi.decodeInput(
        map['allowedMachineSeries'],
        (value) => pulumi.decodeObjectList(
          value,
          MachineSeriesResponseMigrationcenterV1alpha1.fromMap,
        ),
      ),
    );
  }
}
