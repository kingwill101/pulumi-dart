// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_profile_user_settings_code_editor_app_settings_app_lifecycle_management.dart';
import 'user_profile_user_settings_code_editor_app_settings_custom_image.dart';
import 'user_profile_user_settings_code_editor_app_settings_default_resource_spec.dart';

class const UserProfileUserSettingsCodeEditorAppSettings({
  /// Indicates whether idle shutdown is activated for JupyterLab applications. see `appLifecycleManagement` Block below.
  final pulumi.Input<
    UserProfileUserSettingsCodeEditorAppSettingsAppLifecycleManagement?
  >?
  appLifecycleManagement,

  /// The lifecycle configuration that runs before the default lifecycle configuration. It can override changes made in the default lifecycle configuration.
  final pulumi.Input<String?>? builtInLifecycleConfigArn,

  /// A list of custom SageMaker AI images that are configured to run as a CodeEditor app. see Custom Image below.
  final pulumi.Input<
    List<UserProfileUserSettingsCodeEditorAppSettingsCustomImage>?
  >?
  customImages,

  /// Default instance type and the ARN of the SageMaker AI image created on the instance. see Default Resource Spec below.
  final pulumi.Input<
    UserProfileUserSettingsCodeEditorAppSettingsDefaultResourceSpec?
  >?
  defaultResourceSpec,

  /// ARN of the Lifecycle Configurations.
  final pulumi.Input<List<String>?>? lifecycleConfigArns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appLifecycleManagement':
          ?pulumi.Input.mapOptionalInputValue<
            UserProfileUserSettingsCodeEditorAppSettingsAppLifecycleManagement,
            Map<String, dynamic>
          >(appLifecycleManagement, (value) => value.toMap()),
      'builtInLifecycleConfigArn': ?builtInLifecycleConfigArn,
      'customImages':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserProfileUserSettingsCodeEditorAppSettingsCustomImage>,
            List<Map<String, dynamic>>
          >(
            customImages,
            (value) =>
                pulumi.Input.encodeList<
                  UserProfileUserSettingsCodeEditorAppSettingsCustomImage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultResourceSpec':
          ?pulumi.Input.mapOptionalInputValue<
            UserProfileUserSettingsCodeEditorAppSettingsDefaultResourceSpec,
            Map<String, dynamic>
          >(defaultResourceSpec, (value) => value.toMap()),
      'lifecycleConfigArns': ?lifecycleConfigArns,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appLifecycleManagement: pulumi.decodeOptionalObjectInput(
        map['appLifecycleManagement'],
        UserProfileUserSettingsCodeEditorAppSettingsAppLifecycleManagement
            .fromMap,
      ),
      builtInLifecycleConfigArn: pulumi.decodeOptionalInput(
        map['builtInLifecycleConfigArn'],
        pulumi.decodeString,
      ),
      customImages: pulumi.decodeOptionalInput(
        map['customImages'],
        (value) => pulumi.decodeObjectList(
          value,
          UserProfileUserSettingsCodeEditorAppSettingsCustomImage.fromMap,
        ),
      ),
      defaultResourceSpec: pulumi.decodeOptionalObjectInput(
        map['defaultResourceSpec'],
        UserProfileUserSettingsCodeEditorAppSettingsDefaultResourceSpec.fromMap,
      ),
      lifecycleConfigArns: pulumi.decodeOptionalInput(
        map['lifecycleConfigArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
