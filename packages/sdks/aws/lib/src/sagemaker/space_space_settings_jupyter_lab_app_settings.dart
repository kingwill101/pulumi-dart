// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'space_space_settings_jupyter_lab_app_settings_app_lifecycle_management.dart';
import 'space_space_settings_jupyter_lab_app_settings_code_repository.dart';
import 'space_space_settings_jupyter_lab_app_settings_default_resource_spec.dart';

class const SpaceSpaceSettingsJupyterLabAppSettings({
  /// Settings that are used to configure and manage the lifecycle of JupyterLab applications in a space. See `appLifecycleManagement` Block below.
  final pulumi.Input<
    SpaceSpaceSettingsJupyterLabAppSettingsAppLifecycleManagement?
  >?
  appLifecycleManagement,

  /// A list of Git repositories that SageMaker AI automatically displays to users for cloning in the JupyterLab application. See `codeRepository` Block below.
  final pulumi.Input<
    List<SpaceSpaceSettingsJupyterLabAppSettingsCodeRepository>?
  >?
  codeRepositories,

  /// Default instance type and the ARN of the SageMaker AI image created on the instance. See `defaultResourceSpec` Block below.
  required final pulumi.Input<
    SpaceSpaceSettingsJupyterLabAppSettingsDefaultResourceSpec
  >
  defaultResourceSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appLifecycleManagement':
          ?pulumi.Input.mapOptionalInputValue<
            SpaceSpaceSettingsJupyterLabAppSettingsAppLifecycleManagement,
            Map<String, dynamic>
          >(appLifecycleManagement, (value) => value.toMap()),
      'codeRepositories':
          ?pulumi.Input.mapOptionalInputValue<
            List<SpaceSpaceSettingsJupyterLabAppSettingsCodeRepository>,
            List<Map<String, dynamic>>
          >(
            codeRepositories,
            (value) =>
                pulumi.Input.encodeList<
                  SpaceSpaceSettingsJupyterLabAppSettingsCodeRepository,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultResourceSpec':
          pulumi.Input.mapInputValue<
            SpaceSpaceSettingsJupyterLabAppSettingsDefaultResourceSpec,
            Map<String, dynamic>
          >(defaultResourceSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appLifecycleManagement: pulumi.decodeOptionalObjectInput(
        map['appLifecycleManagement'],
        SpaceSpaceSettingsJupyterLabAppSettingsAppLifecycleManagement.fromMap,
      ),
      codeRepositories: pulumi.decodeOptionalInput(
        map['codeRepositories'],
        (value) => pulumi.decodeObjectList(
          value,
          SpaceSpaceSettingsJupyterLabAppSettingsCodeRepository.fromMap,
        ),
      ),
      defaultResourceSpec: pulumi.decodeObjectInput(
        map['defaultResourceSpec'],
        SpaceSpaceSettingsJupyterLabAppSettingsDefaultResourceSpec.fromMap,
      ),
    );
  }
}
