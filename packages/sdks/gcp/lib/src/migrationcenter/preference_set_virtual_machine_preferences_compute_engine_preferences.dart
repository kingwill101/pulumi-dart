// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'preference_set_virtual_machine_preferences_compute_engine_preferences_machine_preferences.dart';

class const PreferenceSetVirtualMachinePreferencesComputeEnginePreferences({
  /// License type to consider when calculating costs for virtual machine insights and recommendations. If unspecified, costs are calculated based on the default licensing plan. Possible values: `LICENSE_TYPE_UNSPECIFIED`, `LICENSE_TYPE_DEFAULT`, `LICENSE_TYPE_BRING_YOUR_OWN_LICENSE`
  final pulumi.Input<String?>? licenseType,

  /// The type of machines to consider when calculating virtual machine migration insights and recommendations. Not all machine types are available in all zones and regions.
  /// Structure is documented below.
  final pulumi.Input<
    PreferenceSetVirtualMachinePreferencesComputeEnginePreferencesMachinePreferences?
  >?
  machinePreferences,

  /// Persistent disk type to use. If unspecified (default), all types are considered, based on available usage data.
  /// Possible values are: `PERSISTENT_DISK_TYPE_STANDARD`, `PERSISTENT_DISK_TYPE_BALANCED`, `PERSISTENT_DISK_TYPE_SSD`.
  final pulumi.Input<String?>? persistentDiskType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'licenseType': ?licenseType,
      'machinePreferences':
          ?pulumi.Input.mapOptionalInputValue<
            PreferenceSetVirtualMachinePreferencesComputeEnginePreferencesMachinePreferences,
            Map<String, dynamic>
          >(machinePreferences, (value) => value.toMap()),
      'persistentDiskType': ?persistentDiskType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      licenseType: pulumi.decodeOptionalInput(
        map['licenseType'],
        pulumi.decodeString,
      ),
      machinePreferences: pulumi.decodeOptionalObjectInput(
        map['machinePreferences'],
        PreferenceSetVirtualMachinePreferencesComputeEnginePreferencesMachinePreferences
            .fromMap,
      ),
      persistentDiskType: pulumi.decodeOptionalInput(
        map['persistentDiskType'],
        pulumi.decodeString,
      ),
    );
  }
}
