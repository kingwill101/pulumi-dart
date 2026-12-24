// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_default_user_settings_canvas_app_settings.dart';
import 'domain_default_user_settings_code_editor_app_settings.dart';
import 'domain_default_user_settings_custom_file_system_config.dart';
import 'domain_default_user_settings_custom_posix_user_config.dart';
import 'domain_default_user_settings_jupyter_lab_app_settings.dart';
import 'domain_default_user_settings_jupyter_server_app_settings.dart';
import 'domain_default_user_settings_kernel_gateway_app_settings.dart';
import 'domain_default_user_settings_rsession_app_settings.dart';
import 'domain_default_user_settings_rstudio_server_pro_app_settings.dart';
import 'domain_default_user_settings_sharing_settings.dart';
import 'domain_default_user_settings_space_storage_settings.dart';
import 'domain_default_user_settings_studio_web_portal_settings.dart';
import 'domain_default_user_settings_tensor_board_app_settings.dart';

class const DomainDefaultUserSettings({
  /// Indicates whether auto-mounting of an EFS volume is supported for the user profile. The `DefaultAsDomain` value is only supported for user profiles. Do not use the `DefaultAsDomain` value when setting this parameter for a domain. Valid values are: `Enabled`, `Disabled`, and `DefaultAsDomain`.
  final pulumi.Input<String?>? autoMountHomeEfs,

  /// The Canvas app settings. See `canvasAppSettings` Block below.
  final pulumi.Input<DomainDefaultUserSettingsCanvasAppSettings?>?
  canvasAppSettings,

  /// The Code Editor application settings. See `codeEditorAppSettings` Block below.
  final pulumi.Input<DomainDefaultUserSettingsCodeEditorAppSettings?>?
  codeEditorAppSettings,

  /// The settings for assigning a custom file system to a user profile. Permitted users can access this file system in Amazon SageMaker AI Studio. See `customFileSystemConfig` Block below.
  final pulumi.Input<List<DomainDefaultUserSettingsCustomFileSystemConfig>?>?
  customFileSystemConfigs,

  /// Details about the POSIX identity that is used for file system operations. See `customPosixUserConfig` Block below.
  final pulumi.Input<DomainDefaultUserSettingsCustomPosixUserConfig?>?
  customPosixUserConfig,

  /// The default experience that the user is directed to when accessing the domain. The supported values are: `studio::`: Indicates that Studio is the default experience. This value can only be passed if StudioWebPortal is set to ENABLED. `app:JupyterServer:`: Indicates that Studio Classic is the default experience.
  final pulumi.Input<String?>? defaultLandingUri,

  /// The execution role ARN for the user.
  required final pulumi.Input<String> executionRole,

  /// The settings for the JupyterLab application. See `jupyterLabAppSettings` Block below.
  final pulumi.Input<DomainDefaultUserSettingsJupyterLabAppSettings?>?
  jupyterLabAppSettings,

  /// The Jupyter server's app settings. See `jupyterServerAppSettings` Block below.
  final pulumi.Input<DomainDefaultUserSettingsJupyterServerAppSettings?>?
  jupyterServerAppSettings,

  /// The kernel gateway app settings. See `kernelGatewayAppSettings` Block below.
  final pulumi.Input<DomainDefaultUserSettingsKernelGatewayAppSettings?>?
  kernelGatewayAppSettings,

  /// The RSession app settings. See `rSessionAppSettings` Block below.
  final pulumi.Input<DomainDefaultUserSettingsRSessionAppSettings?>?
  rSessionAppSettings,

  /// A collection of settings that configure user interaction with the RStudioServerPro app. See `rStudioServerProAppSettings` Block below.
  final pulumi.Input<DomainDefaultUserSettingsRStudioServerProAppSettings?>?
  rStudioServerProAppSettings,

  /// A list of security group IDs that will be attached to the user.
  final pulumi.Input<List<String>?>? securityGroups,

  /// The sharing settings. See `sharingSettings` Block below.
  final pulumi.Input<DomainDefaultUserSettingsSharingSettings?>?
  sharingSettings,

  /// The storage settings for a private space. See `spaceStorageSettings` Block below.
  final pulumi.Input<DomainDefaultUserSettingsSpaceStorageSettings?>?
  spaceStorageSettings,

  /// Whether the user can access Studio. If this value is set to `DISABLED`, the user cannot access Studio, even if that is the default experience for the domain. Valid values are `ENABLED` and `DISABLED`.
  final pulumi.Input<String?>? studioWebPortal,

  /// The Studio Web Portal settings. See `studioWebPortalSettings` Block below.
  final pulumi.Input<DomainDefaultUserSettingsStudioWebPortalSettings?>?
  studioWebPortalSettings,

  /// The TensorBoard app settings. See `tensorBoardAppSettings` Block below.
  final pulumi.Input<DomainDefaultUserSettingsTensorBoardAppSettings?>?
  tensorBoardAppSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoMountHomeEfs': ?autoMountHomeEfs,
      'canvasAppSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultUserSettingsCanvasAppSettings,
            Map<String, dynamic>
          >(canvasAppSettings, (value) => value.toMap()),
      'codeEditorAppSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultUserSettingsCodeEditorAppSettings,
            Map<String, dynamic>
          >(codeEditorAppSettings, (value) => value.toMap()),
      'customFileSystemConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDefaultUserSettingsCustomFileSystemConfig>,
            List<Map<String, dynamic>>
          >(
            customFileSystemConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDefaultUserSettingsCustomFileSystemConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customPosixUserConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultUserSettingsCustomPosixUserConfig,
            Map<String, dynamic>
          >(customPosixUserConfig, (value) => value.toMap()),
      'defaultLandingUri': ?defaultLandingUri,
      'executionRole': executionRole,
      'jupyterLabAppSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultUserSettingsJupyterLabAppSettings,
            Map<String, dynamic>
          >(jupyterLabAppSettings, (value) => value.toMap()),
      'jupyterServerAppSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultUserSettingsJupyterServerAppSettings,
            Map<String, dynamic>
          >(jupyterServerAppSettings, (value) => value.toMap()),
      'kernelGatewayAppSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultUserSettingsKernelGatewayAppSettings,
            Map<String, dynamic>
          >(kernelGatewayAppSettings, (value) => value.toMap()),
      'rSessionAppSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultUserSettingsRSessionAppSettings,
            Map<String, dynamic>
          >(rSessionAppSettings, (value) => value.toMap()),
      'rStudioServerProAppSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultUserSettingsRStudioServerProAppSettings,
            Map<String, dynamic>
          >(rStudioServerProAppSettings, (value) => value.toMap()),
      'securityGroups': ?securityGroups,
      'sharingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultUserSettingsSharingSettings,
            Map<String, dynamic>
          >(sharingSettings, (value) => value.toMap()),
      'spaceStorageSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultUserSettingsSpaceStorageSettings,
            Map<String, dynamic>
          >(spaceStorageSettings, (value) => value.toMap()),
      'studioWebPortal': ?studioWebPortal,
      'studioWebPortalSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultUserSettingsStudioWebPortalSettings,
            Map<String, dynamic>
          >(studioWebPortalSettings, (value) => value.toMap()),
      'tensorBoardAppSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDefaultUserSettingsTensorBoardAppSettings,
            Map<String, dynamic>
          >(tensorBoardAppSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoMountHomeEfs: pulumi.decodeOptionalInput(
        map['autoMountHomeEfs'],
        pulumi.decodeString,
      ),
      canvasAppSettings: pulumi.decodeOptionalObjectInput(
        map['canvasAppSettings'],
        DomainDefaultUserSettingsCanvasAppSettings.fromMap,
      ),
      codeEditorAppSettings: pulumi.decodeOptionalObjectInput(
        map['codeEditorAppSettings'],
        DomainDefaultUserSettingsCodeEditorAppSettings.fromMap,
      ),
      customFileSystemConfigs: pulumi.decodeOptionalInput(
        map['customFileSystemConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDefaultUserSettingsCustomFileSystemConfig.fromMap,
        ),
      ),
      customPosixUserConfig: pulumi.decodeOptionalObjectInput(
        map['customPosixUserConfig'],
        DomainDefaultUserSettingsCustomPosixUserConfig.fromMap,
      ),
      defaultLandingUri: pulumi.decodeOptionalInput(
        map['defaultLandingUri'],
        pulumi.decodeString,
      ),
      executionRole: pulumi.decodeInput(
        map['executionRole'],
        pulumi.decodeString,
      ),
      jupyterLabAppSettings: pulumi.decodeOptionalObjectInput(
        map['jupyterLabAppSettings'],
        DomainDefaultUserSettingsJupyterLabAppSettings.fromMap,
      ),
      jupyterServerAppSettings: pulumi.decodeOptionalObjectInput(
        map['jupyterServerAppSettings'],
        DomainDefaultUserSettingsJupyterServerAppSettings.fromMap,
      ),
      kernelGatewayAppSettings: pulumi.decodeOptionalObjectInput(
        map['kernelGatewayAppSettings'],
        DomainDefaultUserSettingsKernelGatewayAppSettings.fromMap,
      ),
      rSessionAppSettings: pulumi.decodeOptionalObjectInput(
        map['rSessionAppSettings'],
        DomainDefaultUserSettingsRSessionAppSettings.fromMap,
      ),
      rStudioServerProAppSettings: pulumi.decodeOptionalObjectInput(
        map['rStudioServerProAppSettings'],
        DomainDefaultUserSettingsRStudioServerProAppSettings.fromMap,
      ),
      securityGroups: pulumi.decodeOptionalInput(
        map['securityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sharingSettings: pulumi.decodeOptionalObjectInput(
        map['sharingSettings'],
        DomainDefaultUserSettingsSharingSettings.fromMap,
      ),
      spaceStorageSettings: pulumi.decodeOptionalObjectInput(
        map['spaceStorageSettings'],
        DomainDefaultUserSettingsSpaceStorageSettings.fromMap,
      ),
      studioWebPortal: pulumi.decodeOptionalInput(
        map['studioWebPortal'],
        pulumi.decodeString,
      ),
      studioWebPortalSettings: pulumi.decodeOptionalObjectInput(
        map['studioWebPortalSettings'],
        DomainDefaultUserSettingsStudioWebPortalSettings.fromMap,
      ),
      tensorBoardAppSettings: pulumi.decodeOptionalObjectInput(
        map['tensorBoardAppSettings'],
        DomainDefaultUserSettingsTensorBoardAppSettings.fromMap,
      ),
    );
  }
}
