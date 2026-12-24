// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_map_response.dart';
import 'container_port_response.dart';
import 'container_probe_response.dart';
import 'container_properties_response_instance_view.dart';
import 'environment_variable_container_group_profile_response.dart';
import 'resource_requirements_response.dart';
import 'security_context_definition_response.dart';
import 'volume_mount_response.dart';

/// A container instance.
class const ContainerContainerGroupProfileResponse({
  /// The commands to execute within the container instance in exec form.
  final pulumi.Input<List<String>?>? command,

  /// The config map.
  final pulumi.Input<ConfigMapResponse?>? configMap,

  /// The environment variables to set in the container instance.
  final pulumi.Input<List<EnvironmentVariableContainerGroupProfileResponse>?>?
  environmentVariables,

  /// The name of the image used to create the container instance.
  final pulumi.Input<String?>? image,

  /// The instance view of the container instance. Only valid in response.
  required final pulumi.Input<ContainerPropertiesResponseInstanceView>
  instanceView,

  /// The liveness probe.
  final pulumi.Input<ContainerProbeResponse?>? livenessProbe,

  /// The user-provided name of the container instance.
  required final pulumi.Input<String> name,

  /// The exposed ports on the container instance.
  final pulumi.Input<List<ContainerPortResponse>?>? ports,

  /// The readiness probe.
  final pulumi.Input<ContainerProbeResponse?>? readinessProbe,

  /// The resource requirements of the container instance.
  final pulumi.Input<ResourceRequirementsResponse?>? resources,

  /// The container security properties.
  final pulumi.Input<SecurityContextDefinitionResponse?>? securityContext,

  /// The volume mounts available to the container instance.
  final pulumi.Input<List<VolumeMountResponse>?>? volumeMounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'command': ?command,
      'configMap':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigMapResponse,
            Map<String, dynamic>
          >(configMap, (value) => value.toMap()),
      'environmentVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentVariableContainerGroupProfileResponse>,
            List<Map<String, dynamic>>
          >(
            environmentVariables,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentVariableContainerGroupProfileResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image': ?image,
      'instanceView':
          pulumi.Input.mapInputValue<
            ContainerPropertiesResponseInstanceView,
            Map<String, dynamic>
          >(instanceView, (value) => value.toMap()),
      'livenessProbe':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerProbeResponse,
            Map<String, dynamic>
          >(livenessProbe, (value) => value.toMap()),
      'name': name,
      'ports':
          ?pulumi.Input.mapOptionalInputValue<
            List<ContainerPortResponse>,
            List<Map<String, dynamic>>
          >(
            ports,
            (value) =>
                pulumi.Input.encodeList<
                  ContainerPortResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'readinessProbe':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerProbeResponse,
            Map<String, dynamic>
          >(readinessProbe, (value) => value.toMap()),
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceRequirementsResponse,
            Map<String, dynamic>
          >(resources, (value) => value.toMap()),
      'securityContext':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityContextDefinitionResponse,
            Map<String, dynamic>
          >(securityContext, (value) => value.toMap()),
      'volumeMounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumeMountResponse>,
            List<Map<String, dynamic>>
          >(
            volumeMounts,
            (value) =>
                pulumi.Input.encodeList<
                  VolumeMountResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      command: pulumi.decodeOptionalInput(
        map['command'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      configMap: pulumi.decodeOptionalObjectInput(
        map['configMap'],
        ConfigMapResponse.fromMap,
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeObjectList(
          value,
          EnvironmentVariableContainerGroupProfileResponse.fromMap,
        ),
      ),
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      instanceView: pulumi.decodeObjectInput(
        map['instanceView'],
        ContainerPropertiesResponseInstanceView.fromMap,
      ),
      livenessProbe: pulumi.decodeOptionalObjectInput(
        map['livenessProbe'],
        ContainerProbeResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      ports: pulumi.decodeOptionalInput(
        map['ports'],
        (value) =>
            pulumi.decodeObjectList(value, ContainerPortResponse.fromMap),
      ),
      readinessProbe: pulumi.decodeOptionalObjectInput(
        map['readinessProbe'],
        ContainerProbeResponse.fromMap,
      ),
      resources: pulumi.decodeOptionalObjectInput(
        map['resources'],
        ResourceRequirementsResponse.fromMap,
      ),
      securityContext: pulumi.decodeOptionalObjectInput(
        map['securityContext'],
        SecurityContextDefinitionResponse.fromMap,
      ),
      volumeMounts: pulumi.decodeOptionalInput(
        map['volumeMounts'],
        (value) => pulumi.decodeObjectList(value, VolumeMountResponse.fromMap),
      ),
    );
  }
}
