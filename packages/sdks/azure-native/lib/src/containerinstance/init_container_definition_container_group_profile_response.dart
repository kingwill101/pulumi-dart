// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_variable_container_group_profile_response.dart';
import 'init_container_properties_definition_response_instance_view.dart';
import 'security_context_definition_response.dart';
import 'volume_mount_response.dart';

/// The init container definition.
class const InitContainerDefinitionContainerGroupProfileResponse({
  /// The command to execute within the init container in exec form.
  final pulumi.Input<List<String>?>? command,

  /// The environment variables to set in the init container.
  final pulumi.Input<List<EnvironmentVariableContainerGroupProfileResponse>?>?
  environmentVariables,

  /// The image of the init container.
  final pulumi.Input<String?>? image,

  /// The instance view of the init container. Only valid in response.
  required final pulumi.Input<
    InitContainerPropertiesDefinitionResponseInstanceView
  >
  instanceView,

  /// The name for the init container.
  required final pulumi.Input<String> name,

  /// The container security properties.
  final pulumi.Input<SecurityContextDefinitionResponse?>? securityContext,

  /// The volume mounts available to the init container.
  final pulumi.Input<List<VolumeMountResponse>?>? volumeMounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'command': ?command,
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
            InitContainerPropertiesDefinitionResponseInstanceView,
            Map<String, dynamic>
          >(instanceView, (value) => value.toMap()),
      'name': name,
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
        InitContainerPropertiesDefinitionResponseInstanceView.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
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
