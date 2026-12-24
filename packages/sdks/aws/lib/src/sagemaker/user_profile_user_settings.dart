// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_profile_user_settings_canvas_app_settings.dart';
import 'user_profile_user_settings_code_editor_app_settings.dart';
import 'user_profile_user_settings_custom_file_system_config.dart';
import 'user_profile_user_settings_custom_posix_user_config.dart';
import 'user_profile_user_settings_jupyter_lab_app_settings.dart';
import 'user_profile_user_settings_jupyter_server_app_settings.dart';
import 'user_profile_user_settings_kernel_gateway_app_settings.dart';
import 'user_profile_user_settings_rsession_app_settings.dart';
import 'user_profile_user_settings_rstudio_server_pro_app_settings.dart';
import 'user_profile_user_settings_sharing_settings.dart';
import 'user_profile_user_settings_space_storage_settings.dart';
import 'user_profile_user_settings_studio_web_portal_settings.dart';
import 'user_profile_user_settings_tensor_board_app_settings.dart';

class const UserProfileUserSettings({
  /// Indicates whether auto-mounting of an EFS volume is supported for the user profile. The `DefaultAsDomain` value is only supported for user profiles. Do not use the `DefaultAsDomain` value when setting this parameter for a domain. Valid values are: `Enabled`, `Disabled`, and `DefaultAsDomain`.
  final pulumi.Input<String?>? autoMountHomeEfs,

  /// The Canvas app settings. See Canvas App Settings below.
  final pulumi.Input<UserProfileUserSettingsCanvasAppSettings?>?
  canvasAppSettings,

  /// The Code Editor application settings. See Code Editor App Settings below.
  final pulumi.Input<UserProfileUserSettingsCodeEditorAppSettings?>?
  codeEditorAppSettings,

  /// The settings for assigning a custom file system to a user profile. Permitted users can access this file system in Amazon SageMaker AI Studio. See Custom File System Config below.
  final pulumi.Input<List<UserProfileUserSettingsCustomFileSystemConfig>?>?
  customFileSystemConfigs,

  /// Details about the POSIX identity that is used for file system operations. See Custom POSIX User Config below.
  final pulumi.Input<UserProfileUserSettingsCustomPosixUserConfig?>?
  customPosixUserConfig,

  /// The default experience that the user is directed to when accessing the domain. The supported values are: `studio::`: Indicates that Studio is the default experience. This value can only be passed if StudioWebPortal is set to ENABLED. `app:JupyterServer:`: Indicates that Studio Classic is the default experience.
  final pulumi.Input<String?>? defaultLandingUri,

  /// The execution role ARN for the user.
  required final pulumi.Input<String> executionRole,

  /// The settings for the JupyterLab application. See Jupyter Lab App Settings below.
  final pulumi.Input<UserProfileUserSettingsJupyterLabAppSettings?>?
  jupyterLabAppSettings,

  /// The Jupyter server's app settings. See Jupyter Server App Settings below.
  final pulumi.Input<UserProfileUserSettingsJupyterServerAppSettings?>?
  jupyterServerAppSettings,

  /// The kernel gateway app settings. See Kernel Gateway App Settings below.
  final pulumi.Input<UserProfileUserSettingsKernelGatewayAppSettings?>?
  kernelGatewayAppSettings,

  /// The RSession app settings. See RSession App Settings below.
  final pulumi.Input<UserProfileUserSettingsRSessionAppSettings?>?
  rSessionAppSettings,

  /// A collection of settings that configure user interaction with the RStudioServerPro app. See RStudioServerProAppSettings below.
  final pulumi.Input<UserProfileUserSettingsRStudioServerProAppSettings?>?
  rStudioServerProAppSettings,

  /// A list of security group IDs that will be attached to the user.
  final pulumi.Input<List<String>?>? securityGroups,

  /// The sharing settings. See Sharing Settings below.
  final pulumi.Input<UserProfileUserSettingsSharingSettings?>? sharingSettings,

  /// The storage settings for a private space. See Space Storage Settings below.
  final pulumi.Input<UserProfileUserSettingsSpaceStorageSettings?>?
  spaceStorageSettings,

  /// Whether the user can access Studio. If this value is set to `DISABLED`, the user cannot access Studio, even if that is the default experience for the domain. Valid values are `ENABLED` and `DISABLED`.
  final pulumi.Input<String?>? studioWebPortal,

  /// The Studio Web Portal settings. See `studioWebPortalSettings` Block below.
  final pulumi.Input<UserProfileUserSettingsStudioWebPortalSettings?>?
  studioWebPortalSettings,

  /// The TensorBoard app settings. See TensorBoard App Settings below.
  final pulumi.Input<UserProfileUserSettingsTensorBoardAppSettings?>?
  tensorBoardAppSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoMountHomeEfs': ?autoMountHomeEfs,
      'canvasAppSettings':
          ?pulumi.Input.mapOptionalInputValue<
            UserProfileUserSettingsCanvasAppSettings,
            Map<String, dynamic>
          >(canvasAppSettings, (value) => value.toMap()),
      'codeEditorAppSettings':
          ?pulumi.Input.mapOptionalInputValue<
            UserProfileUserSettingsCodeEditorAppSettings,
            Map<String, dynamic>
          >(codeEditorAppSettings, (value) => value.toMap()),
      'customFileSystemConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserProfileUserSettingsCustomFileSystemConfig>,
            List<Map<String, dynamic>>
          >(
            customFileSystemConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  UserProfileUserSettingsCustomFileSystemConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customPosixUserConfig':
          ?pulumi.Input.mapOptionalInputValue<
            UserProfileUserSettingsCustomPosixUserConfig,
            Map<String, dynamic>
          >(customPosixUserConfig, (value) => value.toMap()),
      'defaultLandingUri': ?defaultLandingUri,
      'executionRole': executionRole,
      'jupyterLabAppSettings':
          ?pulumi.Input.mapOptionalInputValue<
            UserProfileUserSettingsJupyterLabAppSettings,
            Map<String, dynamic>
          >(jupyterLabAppSettings, (value) => value.toMap()),
      'jupyterServerAppSettings':
          ?pulumi.Input.mapOptionalInputValue<
            UserProfileUserSettingsJupyterServerAppSettings,
            Map<String, dynamic>
          >(jupyterServerAppSettings, (value) => value.toMap()),
      'kernelGatewayAppSettings':
          ?pulumi.Input.mapOptionalInputValue<
            UserProfileUserSettingsKernelGatewayAppSettings,
            Map<String, dynamic>
          >(kernelGatewayAppSettings, (value) => value.toMap()),
      'rSessionAppSettings':
          ?pulumi.Input.mapOptionalInputValue<
            UserProfileUserSettingsRSessionAppSettings,
            Map<String, dynamic>
          >(rSessionAppSettings, (value) => value.toMap()),
      'rStudioServerProAppSettings':
          ?pulumi.Input.mapOptionalInputValue<
            UserProfileUserSettingsRStudioServerProAppSettings,
            Map<String, dynamic>
          >(rStudioServerProAppSettings, (value) => value.toMap()),
      'securityGroups': ?securityGroups,
      'sharingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            UserProfileUserSettingsSharingSettings,
            Map<String, dynamic>
          >(sharingSettings, (value) => value.toMap()),
      'spaceStorageSettings':
          ?pulumi.Input.mapOptionalInputValue<
            UserProfileUserSettingsSpaceStorageSettings,
            Map<String, dynamic>
          >(spaceStorageSettings, (value) => value.toMap()),
      'studioWebPortal': ?studioWebPortal,
      'studioWebPortalSettings':
          ?pulumi.Input.mapOptionalInputValue<
            UserProfileUserSettingsStudioWebPortalSettings,
            Map<String, dynamic>
          >(studioWebPortalSettings, (value) => value.toMap()),
      'tensorBoardAppSettings':
          ?pulumi.Input.mapOptionalInputValue<
            UserProfileUserSettingsTensorBoardAppSettings,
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
        UserProfileUserSettingsCanvasAppSettings.fromMap,
      ),
      codeEditorAppSettings: pulumi.decodeOptionalObjectInput(
        map['codeEditorAppSettings'],
        UserProfileUserSettingsCodeEditorAppSettings.fromMap,
      ),
      customFileSystemConfigs: pulumi.decodeOptionalInput(
        map['customFileSystemConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          UserProfileUserSettingsCustomFileSystemConfig.fromMap,
        ),
      ),
      customPosixUserConfig: pulumi.decodeOptionalObjectInput(
        map['customPosixUserConfig'],
        UserProfileUserSettingsCustomPosixUserConfig.fromMap,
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
        UserProfileUserSettingsJupyterLabAppSettings.fromMap,
      ),
      jupyterServerAppSettings: pulumi.decodeOptionalObjectInput(
        map['jupyterServerAppSettings'],
        UserProfileUserSettingsJupyterServerAppSettings.fromMap,
      ),
      kernelGatewayAppSettings: pulumi.decodeOptionalObjectInput(
        map['kernelGatewayAppSettings'],
        UserProfileUserSettingsKernelGatewayAppSettings.fromMap,
      ),
      rSessionAppSettings: pulumi.decodeOptionalObjectInput(
        map['rSessionAppSettings'],
        UserProfileUserSettingsRSessionAppSettings.fromMap,
      ),
      rStudioServerProAppSettings: pulumi.decodeOptionalObjectInput(
        map['rStudioServerProAppSettings'],
        UserProfileUserSettingsRStudioServerProAppSettings.fromMap,
      ),
      securityGroups: pulumi.decodeOptionalInput(
        map['securityGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sharingSettings: pulumi.decodeOptionalObjectInput(
        map['sharingSettings'],
        UserProfileUserSettingsSharingSettings.fromMap,
      ),
      spaceStorageSettings: pulumi.decodeOptionalObjectInput(
        map['spaceStorageSettings'],
        UserProfileUserSettingsSpaceStorageSettings.fromMap,
      ),
      studioWebPortal: pulumi.decodeOptionalInput(
        map['studioWebPortal'],
        pulumi.decodeString,
      ),
      studioWebPortalSettings: pulumi.decodeOptionalObjectInput(
        map['studioWebPortalSettings'],
        UserProfileUserSettingsStudioWebPortalSettings.fromMap,
      ),
      tensorBoardAppSettings: pulumi.decodeOptionalObjectInput(
        map['tensorBoardAppSettings'],
        UserProfileUserSettingsTensorBoardAppSettings.fromMap,
      ),
    );
  }
}
