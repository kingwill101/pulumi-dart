// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'task_definition_volume_efs_volume_configuration_authorization_config.dart';

class const TaskDefinitionVolumeEfsVolumeConfiguration({
  /// Configuration block for authorization for the Amazon EFS file system. Detailed below.
  final pulumi.Input<
    TaskDefinitionVolumeEfsVolumeConfigurationAuthorizationConfig?
  >?
  authorizationConfig,

  /// ID of the EFS File System.
  required final pulumi.Input<String> fileSystemId,

  /// Directory within the Amazon EFS file system to mount as the root directory inside the host. If this parameter is omitted, the root of the Amazon EFS volume will be used. Specifying / will have the same effect as omitting this parameter. This argument is ignored when using `authorizationConfig`.
  final pulumi.Input<String?>? rootDirectory,

  /// Whether or not to enable encryption for Amazon EFS data in transit between the Amazon ECS host and the Amazon EFS server. Transit encryption must be enabled if Amazon EFS IAM authorization is used. Valid values: `ENABLED`, `DISABLED`. If this parameter is omitted, the default value of `DISABLED` is used.
  final pulumi.Input<String?>? transitEncryption,

  /// Port to use for transit encryption. If you do not specify a transit encryption port, it will use the port selection strategy that the Amazon EFS mount helper uses.
  final pulumi.Input<int?>? transitEncryptionPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            TaskDefinitionVolumeEfsVolumeConfigurationAuthorizationConfig,
            Map<String, dynamic>
          >(authorizationConfig, (value) => value.toMap()),
      'fileSystemId': fileSystemId,
      'rootDirectory': ?rootDirectory,
      'transitEncryption': ?transitEncryption,
      'transitEncryptionPort': ?transitEncryptionPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationConfig: pulumi.decodeOptionalObjectInput(
        map['authorizationConfig'],
        TaskDefinitionVolumeEfsVolumeConfigurationAuthorizationConfig.fromMap,
      ),
      fileSystemId: pulumi.decodeInput(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      rootDirectory: pulumi.decodeOptionalInput(
        map['rootDirectory'],
        pulumi.decodeString,
      ),
      transitEncryption: pulumi.decodeOptionalInput(
        map['transitEncryption'],
        pulumi.decodeString,
      ),
      transitEncryptionPort: pulumi.decodeOptionalInput(
        map['transitEncryptionPort'],
        pulumi.decodeInt,
      ),
    );
  }
}
