// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'space_space_settings_code_editor_app_settings_app_lifecycle_management.dart';
import 'space_space_settings_code_editor_app_settings_default_resource_spec.dart';

class const SpaceSpaceSettingsCodeEditorAppSettings({
  /// Settings that are used to configure and manage the lifecycle of JupyterLab applications in a space. See `appLifecycleManagement` Block below.
  final pulumi.Input<
    SpaceSpaceSettingsCodeEditorAppSettingsAppLifecycleManagement?
  >?
  appLifecycleManagement,

  /// Default instance type and the ARN of the SageMaker AI image created on the instance. See `defaultResourceSpec` Block below.
  required final pulumi.Input<
    SpaceSpaceSettingsCodeEditorAppSettingsDefaultResourceSpec
  >
  defaultResourceSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appLifecycleManagement':
          ?pulumi.Input.mapOptionalInputValue<
            SpaceSpaceSettingsCodeEditorAppSettingsAppLifecycleManagement,
            Map<String, dynamic>
          >(appLifecycleManagement, (value) => value.toMap()),
      'defaultResourceSpec':
          pulumi.Input.mapInputValue<
            SpaceSpaceSettingsCodeEditorAppSettingsDefaultResourceSpec,
            Map<String, dynamic>
          >(defaultResourceSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appLifecycleManagement: pulumi.decodeOptionalObjectInput(
        map['appLifecycleManagement'],
        SpaceSpaceSettingsCodeEditorAppSettingsAppLifecycleManagement.fromMap,
      ),
      defaultResourceSpec: pulumi.decodeObjectInput(
        map['defaultResourceSpec'],
        SpaceSpaceSettingsCodeEditorAppSettingsDefaultResourceSpec.fromMap,
      ),
    );
  }
}
