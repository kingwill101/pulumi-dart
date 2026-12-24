// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'space_space_settings_jupyter_server_app_settings_code_repository.dart';
import 'space_space_settings_jupyter_server_app_settings_default_resource_spec.dart';

class const SpaceSpaceSettingsJupyterServerAppSettings({
  /// A list of Git repositories that SageMaker AI automatically displays to users for cloning in the JupyterServer application. See `codeRepository` Block below.
  final pulumi.Input<
    List<SpaceSpaceSettingsJupyterServerAppSettingsCodeRepository>?
  >?
  codeRepositories,

  /// Default instance type and the ARN of the SageMaker AI image created on the instance. See `defaultResourceSpec` Block below.
  required final pulumi.Input<
    SpaceSpaceSettingsJupyterServerAppSettingsDefaultResourceSpec
  >
  defaultResourceSpec,

  /// ARN of the Lifecycle Configurations.
  final pulumi.Input<List<String>?>? lifecycleConfigArns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'codeRepositories':
          ?pulumi.Input.mapOptionalInputValue<
            List<SpaceSpaceSettingsJupyterServerAppSettingsCodeRepository>,
            List<Map<String, dynamic>>
          >(
            codeRepositories,
            (value) =>
                pulumi.Input.encodeList<
                  SpaceSpaceSettingsJupyterServerAppSettingsCodeRepository,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultResourceSpec':
          pulumi.Input.mapInputValue<
            SpaceSpaceSettingsJupyterServerAppSettingsDefaultResourceSpec,
            Map<String, dynamic>
          >(defaultResourceSpec, (value) => value.toMap()),
      'lifecycleConfigArns': ?lifecycleConfigArns,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codeRepositories: pulumi.decodeOptionalInput(
        map['codeRepositories'],
        (value) => pulumi.decodeObjectList(
          value,
          SpaceSpaceSettingsJupyterServerAppSettingsCodeRepository.fromMap,
        ),
      ),
      defaultResourceSpec: pulumi.decodeObjectInput(
        map['defaultResourceSpec'],
        SpaceSpaceSettingsJupyterServerAppSettingsDefaultResourceSpec.fromMap,
      ),
      lifecycleConfigArns: pulumi.decodeOptionalInput(
        map['lifecycleConfigArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
