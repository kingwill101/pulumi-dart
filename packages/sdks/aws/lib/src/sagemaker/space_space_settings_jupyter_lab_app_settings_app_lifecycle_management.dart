// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'space_space_settings_jupyter_lab_app_settings_app_lifecycle_management_idle_settings.dart';

class const SpaceSpaceSettingsJupyterLabAppSettingsAppLifecycleManagement({
  /// Settings related to idle shutdown of Studio applications. See `idleSettings` Block below.
  final pulumi.Input<
    SpaceSpaceSettingsJupyterLabAppSettingsAppLifecycleManagementIdleSettings?
  >?
  idleSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idleSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SpaceSpaceSettingsJupyterLabAppSettingsAppLifecycleManagementIdleSettings,
            Map<String, dynamic>
          >(idleSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idleSettings: pulumi.decodeOptionalObjectInput(
        map['idleSettings'],
        SpaceSpaceSettingsJupyterLabAppSettingsAppLifecycleManagementIdleSettings
            .fromMap,
      ),
    );
  }
}
