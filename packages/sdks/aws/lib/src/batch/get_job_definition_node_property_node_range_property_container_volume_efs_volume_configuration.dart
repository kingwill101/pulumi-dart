// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_job_definition_node_property_node_range_property_container_volume_efs_volume_configuration_authorization_config.dart';

class const GetJobDefinitionNodePropertyNodeRangePropertyContainerVolumeEfsVolumeConfiguration({
  /// Authorization configuration details for the Amazon EFS file system. See `authorizationConfig` below.
  required final pulumi.Input<
    List<
      GetJobDefinitionNodePropertyNodeRangePropertyContainerVolumeEfsVolumeConfigurationAuthorizationConfig
    >
  >
  authorizationConfigs,

  /// Amazon EFS file system ID to use.
  required final pulumi.Input<String> fileSystemId,

  /// Directory within the Amazon EFS file system to mount as the root directory inside the host.
  required final pulumi.Input<String> rootDirectory,

  /// Whether to enable encryption for Amazon EFS data in transit between the Amazon ECS host and the Amazon EFS server.
  required final pulumi.Input<String> transitEncryption,

  /// Port to use when sending encrypted data between the Amazon ECS host and the Amazon EFS server.
  required final pulumi.Input<int> transitEncryptionPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetJobDefinitionNodePropertyNodeRangePropertyContainerVolumeEfsVolumeConfigurationAuthorizationConfig
            >,
            List<Map<String, dynamic>>
          >(
            authorizationConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionNodePropertyNodeRangePropertyContainerVolumeEfsVolumeConfigurationAuthorizationConfig,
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
          GetJobDefinitionNodePropertyNodeRangePropertyContainerVolumeEfsVolumeConfigurationAuthorizationConfig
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
