// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_task_definition_volume_efs_volume_configuration_authorization_config.dart';

class const GetTaskDefinitionVolumeEfsVolumeConfiguration({
  /// Configuration block for authorization for the Amazon FSx for Windows File Server file system. See `fsx_windows_file_server_volume_configuration.authorization_config` Block for details.
  required final pulumi.Input<
    List<GetTaskDefinitionVolumeEfsVolumeConfigurationAuthorizationConfig>
  >
  authorizationConfigs,

  /// Amazon FSx for Windows File Server file system ID used.
  required final pulumi.Input<String> fileSystemId,

  /// Directory within the Amazon S3 Files file system to mount as the root directory.
  required final pulumi.Input<String> rootDirectory,

  /// Whether encryption is enabled for Amazon EFS data in transit between the Amazon ECS host and the Amazon EFS server.
  required final pulumi.Input<String> transitEncryption,

  /// Port used for sending encrypted data between the ECS host and the S3 Files file system.
  required final pulumi.Input<int> transitEncryptionPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetTaskDefinitionVolumeEfsVolumeConfigurationAuthorizationConfig
            >,
            List<Map<String, dynamic>>
          >(
            authorizationConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetTaskDefinitionVolumeEfsVolumeConfigurationAuthorizationConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fileSystemId': fileSystemId,
      'rootDirectory': rootDirectory,
      'transitEncryption': transitEncryption,
      'transitEncryptionPort': transitEncryptionPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationConfigs: pulumi.decodeInput(
        map['authorizationConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTaskDefinitionVolumeEfsVolumeConfigurationAuthorizationConfig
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
      transitEncryption: pulumi.decodeInput(
        map['transitEncryption'],
        pulumi.decodeString,
      ),
      transitEncryptionPort: pulumi.decodeInput(
        map['transitEncryptionPort'],
        pulumi.decodeInt,
      ),
    );
  }
}
