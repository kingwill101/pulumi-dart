// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_job_definition_node_property_node_range_property_container_volume_efs_volume_configuration.dart';
import 'get_job_definition_node_property_node_range_property_container_volume_host.dart';

class const GetJobDefinitionNodePropertyNodeRangePropertyContainerVolume({
  /// Amazon Elastic File System configuration for job storage. See `efsVolumeConfiguration` below.
  required final pulumi.Input<
    List<
      GetJobDefinitionNodePropertyNodeRangePropertyContainerVolumeEfsVolumeConfiguration
    >
  >
  efsVolumeConfigurations,

  /// Contents of the host parameter determine whether your data volume persists on the host container instance and where it's stored. See `host` below.
  required final pulumi.Input<
    List<GetJobDefinitionNodePropertyNodeRangePropertyContainerVolumeHost>
  >
  hosts,

  /// Name of the job definition to register. It can be up to 128 letters long. It can contain uppercase and lowercase letters, numbers, hyphens (-), and underscores (_).
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'efsVolumeConfigurations':
          pulumi.Input.mapInputValue<
            List<
              GetJobDefinitionNodePropertyNodeRangePropertyContainerVolumeEfsVolumeConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            efsVolumeConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionNodePropertyNodeRangePropertyContainerVolumeEfsVolumeConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hosts':
          pulumi.Input.mapInputValue<
            List<
              GetJobDefinitionNodePropertyNodeRangePropertyContainerVolumeHost
            >,
            List<Map<String, dynamic>>
          >(
            hosts,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionNodePropertyNodeRangePropertyContainerVolumeHost,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      efsVolumeConfigurations: pulumi.decodeInput(
        map['efsVolumeConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionNodePropertyNodeRangePropertyContainerVolumeEfsVolumeConfiguration
              .fromMap,
        ),
      ),
      hosts: pulumi.decodeInput(
        map['hosts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionNodePropertyNodeRangePropertyContainerVolumeHost
              .fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
