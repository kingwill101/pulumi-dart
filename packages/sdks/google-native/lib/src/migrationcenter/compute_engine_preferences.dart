// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compute_engine_preferences_license_type.dart';
import 'machine_preferences.dart';

/// The user preferences relating to Compute Engine target platform.
class const ComputeEnginePreferences({
  /// License type to consider when calculating costs for virtual machine insights and recommendations. If unspecified, costs are calculated based on the default licensing plan.
  final pulumi.Input<ComputeEnginePreferencesLicenseType?>? licenseType,

  /// Preferences concerning the machine types to consider on Compute Engine.
  final pulumi.Input<MachinePreferences?>? machinePreferences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'licenseType':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeEnginePreferencesLicenseType,
            String
          >(licenseType, (value) => value.wireValue),
      'machinePreferences':
          ?pulumi.Input.mapOptionalInputValue<
            MachinePreferences,
            Map<String, dynamic>
          >(machinePreferences, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      licenseType: pulumi.decodeEnumOptionalInput(
        map['licenseType'],
        ComputeEnginePreferencesLicenseType.fromValue,
      ),
      machinePreferences: pulumi.decodeOptionalObjectInput(
        map['machinePreferences'],
        MachinePreferences.fromMap,
      ),
    );
  }
}
