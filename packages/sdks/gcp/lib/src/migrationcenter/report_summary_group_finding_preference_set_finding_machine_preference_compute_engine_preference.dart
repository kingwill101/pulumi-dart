// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_summary_group_finding_preference_set_finding_machine_preference_compute_engine_preference_machine_preference.dart';

class const ReportSummaryGroupFindingPreferenceSetFindingMachinePreferenceComputeEnginePreference({
  /// (Output)
  /// Possible values:
  /// LICENSE_TYPE_DEFAULT
  /// LICENSE_TYPE_BRING_YOUR_OWN_LICENSE
  final pulumi.Input<String?>? licenseType,

  /// (Output)
  /// The type of machines to consider when calculating virtual machine migration
  /// insights and recommendations.
  /// Not all machine types are available in all zones and regions.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      ReportSummaryGroupFindingPreferenceSetFindingMachinePreferenceComputeEnginePreferenceMachinePreference
    >?
  >?
  machinePreferences,

  /// (Output)
  /// Possible values:
  /// PERSISTENT_DISK_TYPE_STANDARD
  /// PERSISTENT_DISK_TYPE_BALANCED
  /// PERSISTENT_DISK_TYPE_SSD
  final pulumi.Input<String?>? persistentDiskType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'licenseType': ?licenseType,
      'machinePreferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ReportSummaryGroupFindingPreferenceSetFindingMachinePreferenceComputeEnginePreferenceMachinePreference
            >,
            List<Map<String, dynamic>>
          >(
            machinePreferences,
            (value) =>
                pulumi.Input.encodeList<
                  ReportSummaryGroupFindingPreferenceSetFindingMachinePreferenceComputeEnginePreferenceMachinePreference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'persistentDiskType': ?persistentDiskType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      licenseType: pulumi.decodeOptionalInput(
        map['licenseType'],
        pulumi.decodeString,
      ),
      machinePreferences: pulumi.decodeOptionalInput(
        map['machinePreferences'],
        (value) => pulumi.decodeObjectList(
          value,
          ReportSummaryGroupFindingPreferenceSetFindingMachinePreferenceComputeEnginePreferenceMachinePreference
              .fromMap,
        ),
      ),
      persistentDiskType: pulumi.decodeOptionalInput(
        map['persistentDiskType'],
        pulumi.decodeString,
      ),
    );
  }
}
