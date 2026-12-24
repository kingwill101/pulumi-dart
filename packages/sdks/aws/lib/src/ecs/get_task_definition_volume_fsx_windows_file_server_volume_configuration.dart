// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_task_definition_volume_fsx_windows_file_server_volume_configuration_authorization_config.dart';

class const GetTaskDefinitionVolumeFsxWindowsFileServerVolumeConfiguration({
  /// Configuration block for authorization for the Amazon FSx for Windows File Server file system. See `fsx_windows_file_server_volume_configuration.authorization_config` Block for details.
  required final pulumi.Input<
    List<
      GetTaskDefinitionVolumeFsxWindowsFileServerVolumeConfigurationAuthorizationConfig
    >
  >
  authorizationConfigs,

  /// Amazon FSx for Windows File Server file system ID used.
  required final pulumi.Input<String> fileSystemId,

  /// Directory within the Amazon S3 Files file system to mount as the root directory.
  required final pulumi.Input<String> rootDirectory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetTaskDefinitionVolumeFsxWindowsFileServerVolumeConfigurationAuthorizationConfig
            >,
            List<Map<String, dynamic>>
          >(
            authorizationConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetTaskDefinitionVolumeFsxWindowsFileServerVolumeConfigurationAuthorizationConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fileSystemId': fileSystemId,
      'rootDirectory': rootDirectory,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationConfigs: pulumi.decodeInput(
        map['authorizationConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTaskDefinitionVolumeFsxWindowsFileServerVolumeConfigurationAuthorizationConfig
              .fromMap,
        ),
      ),
      fileSystemId: pulumi.decodeInput(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      rootDirectory: pulumi.decodeInput(
        map['rootDirectory'],
        pulumi.decodeString,
      ),
    );
  }
}
