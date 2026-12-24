// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'space_space_settings_code_editor_app_settings_app_lifecycle_management_idle_settings.dart';

class const SpaceSpaceSettingsCodeEditorAppSettingsAppLifecycleManagement({
  /// Settings related to idle shutdown of Studio applications. See `idleSettings` Block below.
  final pulumi.Input<
    SpaceSpaceSettingsCodeEditorAppSettingsAppLifecycleManagementIdleSettings?
  >?
  idleSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idleSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SpaceSpaceSettingsCodeEditorAppSettingsAppLifecycleManagementIdleSettings,
            Map<String, dynamic>
          >(idleSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idleSettings: pulumi.decodeOptionalObjectInput(
        map['idleSettings'],
        SpaceSpaceSettingsCodeEditorAppSettingsAppLifecycleManagementIdleSettings
            .fromMap,
      ),
    );
  }
}
