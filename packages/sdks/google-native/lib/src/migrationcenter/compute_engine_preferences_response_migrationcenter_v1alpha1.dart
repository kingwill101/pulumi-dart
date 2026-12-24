// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'machine_preferences_response_migrationcenter_v1alpha1.dart';

/// The user preferences relating to Compute Engine target platform.
class const ComputeEnginePreferencesResponseMigrationcenterV1alpha1({
  /// License type to consider when calculating costs for virtual machine insights and recommendations. If unspecified, costs are calculated based on the default licensing plan.
  required final pulumi.Input<String> licenseType,

  /// Preferences concerning the machine types to consider on Compute Engine.
  required final pulumi.Input<MachinePreferencesResponseMigrationcenterV1alpha1>
  machinePreferences,

  /// Persistent disk type to use. If unspecified (default), all types are considered, based on available usage data.
  required final pulumi.Input<String> persistentDiskType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'licenseType': licenseType,
      'machinePreferences':
          pulumi.Input.mapInputValue<
            MachinePreferencesResponseMigrationcenterV1alpha1,
            Map<String, dynamic>
          >(machinePreferences, (value) => value.toMap()),
      'persistentDiskType': persistentDiskType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      licenseType: pulumi.decodeInput(map['licenseType'], pulumi.decodeString),
      machinePreferences: pulumi.decodeObjectInput(
        map['machinePreferences'],
        MachinePreferencesResponseMigrationcenterV1alpha1.fromMap,
      ),
      persistentDiskType: pulumi.decodeInput(
        map['persistentDiskType'],
        pulumi.decodeString,
      ),
    );
  }
}
