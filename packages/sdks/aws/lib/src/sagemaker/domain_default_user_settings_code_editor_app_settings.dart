// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_default_user_settings_code_editor_app_settings_app_lifecycle_management.dart';
import 'domain_default_user_settings_code_editor_app_settings_custom_image.dart';
import 'domain_default_user_settings_code_editor_app_settings_default_resource_spec.dart';

class const DomainDefaultUserSettingsCodeEditorAppSettings({
  /// Indicates whether idle shutdown is activated for JupyterLab applications. see `appLifecycleManagement` Block below.
  final pulumi.Input<
    DomainDefaultUserSettingsCodeEditorAppSettingsAppLifecycleManagement?
  >?
  appLifecycleManagement,

  /// The lifecycle configuration that runs before the default lifecycle configuration. It can override changes made in the default lifecycle configuration.
  final pulumi.Input<String?>? builtInLifecycleConfigArn,

  /// A list of custom SageMaker AI images that are configured to run as a CodeEditor app. see `customImage` Block below.
  final pulumi.Input<
    List<DomainDefaultUserSettingsCodeEditorAppSettingsCustomImage>?
  >?
  customImages,

  /// Default instance type and the ARN of the SageMaker AI image created on the instance. see `defaultResourceSpec` Block below.
  final pulumi.Input<
    DomainDefaultUserSettingsCodeEditorAppSettingsDefaultResourceSpec?
  >?
  defaultResourceSpec,

  /// ARN of the Lifecycle Configurations.
  final pulumi.Input<List<String>?>? lifecycleConfigArns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appLifecycleManagement':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultUserSettingsCodeEditorAppSettingsAppLifecycleManagement,
            Map<String, dynamic>
          >(appLifecycleManagement, (value) => value.toMap()),
      'builtInLifecycleConfigArn': ?builtInLifecycleConfigArn,
      'customImages':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDefaultUserSettingsCodeEditorAppSettingsCustomImage>,
            List<Map<String, dynamic>>
          >(
            customImages,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDefaultUserSettingsCodeEditorAppSettingsCustomImage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultResourceSpec':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultUserSettingsCodeEditorAppSettingsDefaultResourceSpec,
            Map<String, dynamic>
          >(defaultResourceSpec, (value) => value.toMap()),
      'lifecycleConfigArns': ?lifecycleConfigArns,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appLifecycleManagement: pulumi.decodeOptionalObjectInput(
        map['appLifecycleManagement'],
        DomainDefaultUserSettingsCodeEditorAppSettingsAppLifecycleManagement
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
          DomainDefaultUserSettingsCodeEditorAppSettingsCustomImage.fromMap,
        ),
      ),
      defaultResourceSpec: pulumi.decodeOptionalObjectInput(
        map['defaultResourceSpec'],
        DomainDefaultUserSettingsCodeEditorAppSettingsDefaultResourceSpec
            .fromMap,
      ),
      lifecycleConfigArns: pulumi.decodeOptionalInput(
        map['lifecycleConfigArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
