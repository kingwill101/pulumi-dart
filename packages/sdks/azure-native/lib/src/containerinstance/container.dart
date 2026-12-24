// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_map.dart';
import 'container_port.dart';
import 'container_probe.dart';
import 'environment_variable.dart';
import 'resource_requirements.dart';
import 'security_context_definition.dart';
import 'volume_mount.dart';

/// A container instance.
class const Container({
  /// The commands to execute within the container instance in exec form.
  final pulumi.Input<List<String>?>? command,

  /// The config map.
  final pulumi.Input<ConfigMap?>? configMap,

  /// The environment variables to set in the container instance.
  final pulumi.Input<List<EnvironmentVariable>?>? environmentVariables,

  /// The name of the image used to create the container instance.
  final pulumi.Input<String?>? image,

  /// The liveness probe.
  final pulumi.Input<ContainerProbe?>? livenessProbe,

  /// The user-provided name of the container instance.
  required final pulumi.Input<String> name,

  /// The exposed ports on the container instance.
  final pulumi.Input<List<ContainerPort>?>? ports,

  /// The readiness probe.
  final pulumi.Input<ContainerProbe?>? readinessProbe,

  /// The resource requirements of the container instance.
  final pulumi.Input<ResourceRequirements?>? resources,

  /// The container security properties.
  final pulumi.Input<SecurityContextDefinition?>? securityContext,

  /// The volume mounts available to the container instance.
  final pulumi.Input<List<VolumeMount>?>? volumeMounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'command': ?command,
      'configMap':
          ?pulumi.Input.mapOptionalInputValue<ConfigMap, Map<String, dynamic>>(
            configMap,
            (value) => value.toMap(),
          ),
      'environmentVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentVariable>,
            List<Map<String, dynamic>>
          >(
            environmentVariables,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentVariable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image': ?image,
      'livenessProbe':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerProbe,
            Map<String, dynamic>
          >(livenessProbe, (value) => value.toMap()),
      'name': name,
      'ports':
          ?pulumi.Input.mapOptionalInputValue<
            List<ContainerPort>,
            List<Map<String, dynamic>>
          >(
            ports,
            (value) =>
                pulumi.Input.encodeList<ContainerPort, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'readinessProbe':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerProbe,
            Map<String, dynamic>
          >(readinessProbe, (value) => value.toMap()),
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceRequirements,
            Map<String, dynamic>
          >(resources, (value) => value.toMap()),
      'securityContext':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityContextDefinition,
            Map<String, dynamic>
          >(securityContext, (value) => value.toMap()),
      'volumeMounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumeMount>,
            List<Map<String, dynamic>>
          >(
            volumeMounts,
            (value) =>
                pulumi.Input.encodeList<VolumeMount, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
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
        ConfigMap.fromMap,
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeObjectList(value, EnvironmentVariable.fromMap),
      ),
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      livenessProbe: pulumi.decodeOptionalObjectInput(
        map['livenessProbe'],
        ContainerProbe.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      ports: pulumi.decodeOptionalInput(
        map['ports'],
        (value) => pulumi.decodeObjectList(value, ContainerPort.fromMap),
      ),
      readinessProbe: pulumi.decodeOptionalObjectInput(
        map['readinessProbe'],
        ContainerProbe.fromMap,
      ),
      resources: pulumi.decodeOptionalObjectInput(
        map['resources'],
        ResourceRequirements.fromMap,
      ),
      securityContext: pulumi.decodeOptionalObjectInput(
        map['securityContext'],
        SecurityContextDefinition.fromMap,
      ),
      volumeMounts: pulumi.decodeOptionalInput(
        map['volumeMounts'],
        (value) => pulumi.decodeObjectList(value, VolumeMount.fromMap),
      ),
    );
  }
}
