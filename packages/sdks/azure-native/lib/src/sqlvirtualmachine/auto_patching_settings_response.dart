// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Set a patching window during which Windows and SQL patches will be applied.
class AutoPatchingSettingsResponse {
  /// Additional Patch to be enable or enabled on the SQL Virtual Machine.
  final pulumi.Input<String?>? additionalVmPatch;

  /// Day of week to apply the patch on.
  final pulumi.Input<String?>? dayOfWeek;

  /// Enable or disable autopatching on SQL virtual machine.
  final pulumi.Input<bool?>? enable;

  /// Duration of patching.
  final pulumi.Input<int?>? maintenanceWindowDuration;

  /// Hour of the day when patching is initiated. Local VM time.
  final pulumi.Input<int?>? maintenanceWindowStartingHour;

  /// Creates a new [AutoPatchingSettingsResponse].
  /// [additionalVmPatch] Additional Patch to be enable or enabled on the SQL Virtual Machine.
  /// [dayOfWeek] Day of week to apply the patch on.
  /// [enable] Enable or disable autopatching on SQL virtual machine.
  /// [maintenanceWindowDuration] Duration of patching.
  /// [maintenanceWindowStartingHour] Hour of the day when patching is initiated. Local VM time.
  new({
    pulumi.Input<String?>? additionalVmPatch,
    this.dayOfWeek,
    this.enable,
    this.maintenanceWindowDuration,
    this.maintenanceWindowStartingHour,
  }) : additionalVmPatch =
           additionalVmPatch ?? pulumi.Input.fromValue('NotSet');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalVmPatch': ?additionalVmPatch,
      'dayOfWeek': ?dayOfWeek,
      'enable': ?enable,
      'maintenanceWindowDuration': ?maintenanceWindowDuration,
      'maintenanceWindowStartingHour': ?maintenanceWindowStartingHour,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalVmPatch: pulumi.decodeOptionalInput(
        map['additionalVmPatch'],
        pulumi.decodeString,
      ),
      dayOfWeek: pulumi.decodeOptionalInput(
        map['dayOfWeek'],
        pulumi.decodeString,
      ),
      enable: pulumi.decodeOptionalInput(map['enable'], pulumi.decodeBool),
      maintenanceWindowDuration: pulumi.decodeOptionalInput(
        map['maintenanceWindowDuration'],
        pulumi.decodeInt,
      ),
      maintenanceWindowStartingHour: pulumi.decodeOptionalInput(
        map['maintenanceWindowStartingHour'],
        pulumi.decodeInt,
      ),
    );
  }
}
