// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'machine_preferences_response.dart';

/// The user preferences relating to Compute Engine target platform.
class const ComputeEnginePreferencesResponse({
  /// License type to consider when calculating costs for virtual machine insights and recommendations. If unspecified, costs are calculated based on the default licensing plan.
  required final pulumi.Input<String> licenseType,

  /// Preferences concerning the machine types to consider on Compute Engine.
  required final pulumi.Input<MachinePreferencesResponse> machinePreferences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'licenseType': licenseType,
      'machinePreferences':
          pulumi.Input.mapInputValue<
            MachinePreferencesResponse,
            Map<String, dynamic>
          >(machinePreferences, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      licenseType: pulumi.decodeInput(map['licenseType'], pulumi.decodeString),
      machinePreferences: pulumi.decodeObjectInput(
        map['machinePreferences'],
        MachinePreferencesResponse.fromMap,
      ),
    );
  }
}
