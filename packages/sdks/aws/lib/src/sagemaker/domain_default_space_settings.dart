// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_default_space_settings_custom_file_system_config.dart';
import 'domain_default_space_settings_custom_posix_user_config.dart';
import 'domain_default_space_settings_jupyter_lab_app_settings.dart';
import 'domain_default_space_settings_jupyter_server_app_settings.dart';
import 'domain_default_space_settings_kernel_gateway_app_settings.dart';
import 'domain_default_space_settings_space_storage_settings.dart';

class const DomainDefaultSpaceSettings({
  /// The settings for assigning a custom file system to a user profile. Permitted users can access this file system in Amazon SageMaker AI Studio. See `customFileSystemConfig` Block below.
  final pulumi.Input<List<DomainDefaultSpaceSettingsCustomFileSystemConfig>?>?
  customFileSystemConfigs,

  /// Details about the POSIX identity that is used for file system operations. See `customPosixUserConfig` Block below.
  final pulumi.Input<DomainDefaultSpaceSettingsCustomPosixUserConfig?>?
  customPosixUserConfig,

  /// The execution role for the space.
  required final pulumi.Input<String> executionRole,

  /// The settings for the JupyterLab application. See `jupyterLabAppSettings` Block below.
  final pulumi.Input<DomainDefaultSpaceSettingsJupyterLabAppSettings?>?
  jupyterLabAppSettings,

  /// The Jupyter server's app settings. See `jupyterServerAppSettings` Block below.
  final pulumi.Input<DomainDefaultSpaceSettingsJupyterServerAppSettings?>?
  jupyterServerAppSettings,

  /// The kernel gateway app settings. See `kernelGatewayAppSettings` Block below.
  final pulumi.Input<DomainDefaultSpaceSettingsKernelGatewayAppSettings?>?
  kernelGatewayAppSettings,

  /// Security groups for the VPC that the space uses for communication.
  final pulumi.Input<List<String>?>? securityGroups,

  /// The storage settings for a private space. See `spaceStorageSettings` Block below.
  final pulumi.Input<DomainDefaultSpaceSettingsSpaceStorageSettings?>?
  spaceStorageSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customFileSystemConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDefaultSpaceSettingsCustomFileSystemConfig>,
            List<Map<String, dynamic>>
          >(
            customFileSystemConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDefaultSpaceSettingsCustomFileSystemConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customPosixUserConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultSpaceSettingsCustomPosixUserConfig,
            Map<String, dynamic>
          >(customPosixUserConfig, (value) => value.toMap()),
      'executionRole': executionRole,
      'jupyterLabAppSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultSpaceSettingsJupyterLabAppSettings,
            Map<String, dynamic>
          >(jupyterLabAppSettings, (value) => value.toMap()),
      'jupyterServerAppSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultSpaceSettingsJupyterServerAppSettings,
            Map<String, dynamic>
          >(jupyterServerAppSettings, (value) => value.toMap()),
      'kernelGatewayAppSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultSpaceSettingsKernelGatewayAppSettings,
            Map<String, dynamic>
          >(kernelGatewayAppSettings, (value) => value.toMap()),
      'securityGroups': ?securityGroups,
      'spaceStorageSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultSpaceSettingsSpaceStorageSettings,
            Map<String, dynamic>
          >(spaceStorageSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customFileSystemConfigs: pulumi.decodeOptionalInput(
        map['customFileSystemConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDefaultSpaceSettingsCustomFileSystemConfig.fromMap,
        ),
      ),
      customPosixUserConfig: pulumi.decodeOptionalObjectInput(
        map['customPosixUserConfig'],
        DomainDefaultSpaceSettingsCustomPosixUserConfig.fromMap,
      ),
      executionRole: pulumi.decodeInput(
        map['executionRole'],
        pulumi.decodeString,
      ),
      jupyterLabAppSettings: pulumi.decodeOptionalObjectInput(
        map['jupyterLabAppSettings'],
        DomainDefaultSpaceSettingsJupyterLabAppSettings.fromMap,
      ),
      jupyterServerAppSettings: pulumi.decodeOptionalObjectInput(
        map['jupyterServerAppSettings'],
        DomainDefaultSpaceSettingsJupyterServerAppSettings.fromMap,
      ),
      kernelGatewayAppSettings: pulumi.decodeOptionalObjectInput(
        map['kernelGatewayAppSettings'],
        DomainDefaultSpaceSettingsKernelGatewayAppSettings.fromMap,
      ),
      securityGroups: pulumi.decodeOptionalInput(
        map['securityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      spaceStorageSettings: pulumi.decodeOptionalObjectInput(
        map['spaceStorageSettings'],
        DomainDefaultSpaceSettingsSpaceStorageSettings.fromMap,
      ),
    );
  }
}
