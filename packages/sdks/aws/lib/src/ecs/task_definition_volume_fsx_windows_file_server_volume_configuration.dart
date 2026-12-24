// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'task_definition_volume_fsx_windows_file_server_volume_configuration_authorization_config.dart';

class const TaskDefinitionVolumeFsxWindowsFileServerVolumeConfiguration({
  /// Configuration block for authorization for the Amazon FSx for Windows File Server file system detailed below.
  required final pulumi.Input<
    TaskDefinitionVolumeFsxWindowsFileServerVolumeConfigurationAuthorizationConfig
  >
  authorizationConfig,

  /// Amazon FSx for Windows File Server file system ID to use.
  required final pulumi.Input<String> fileSystemId,

  /// Directory within the Amazon FSx for Windows File Server file system to mount as the root directory inside the host.
  required final pulumi.Input<String> rootDirectory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationConfig':
          pulumi.Input.mapInputValue<
            TaskDefinitionVolumeFsxWindowsFileServerVolumeConfigurationAuthorizationConfig,
            Map<String, dynamic>
          >(authorizationConfig, (value) => value.toMap()),
      'fileSystemId': fileSystemId,
      'rootDirectory': rootDirectory,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationConfig: pulumi.decodeObjectInput(
        map['authorizationConfig'],
        TaskDefinitionVolumeFsxWindowsFileServerVolumeConfigurationAuthorizationConfig
            .fromMap,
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
