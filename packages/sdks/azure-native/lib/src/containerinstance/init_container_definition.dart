// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_variable.dart';
import 'security_context_definition.dart';
import 'volume_mount.dart';

/// The init container definition.
class const InitContainerDefinition({
  /// The command to execute within the init container in exec form.
  final pulumi.Input<List<String>?>? command,

  /// The environment variables to set in the init container.
  final pulumi.Input<List<EnvironmentVariable>?>? environmentVariables,

  /// The image of the init container.
  final pulumi.Input<String?>? image,

  /// The name for the init container.
  required final pulumi.Input<String> name,

  /// The container security properties.
  final pulumi.Input<SecurityContextDefinition?>? securityContext,

  /// The volume mounts available to the init container.
  final pulumi.Input<List<VolumeMount>?>? volumeMounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'command': ?command,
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
      'name': name,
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
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeObjectList(value, EnvironmentVariable.fromMap),
      ),
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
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
