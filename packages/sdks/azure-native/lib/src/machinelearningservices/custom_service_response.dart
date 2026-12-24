// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'docker_response.dart';
import 'endpoint_response.dart';
import 'environment_variable_response.dart';
import 'image_response.dart';
import 'jupyter_kernel_config_response.dart';
import 'volume_definition_response.dart';

/// Specifies the custom service configuration
class const CustomServiceResponse({
  /// Describes the docker settings for the image
  final pulumi.Input<DockerResponse?>? docker,

  /// Configuring the endpoints for the container
  final pulumi.Input<List<EndpointResponse>?>? endpoints,

  /// Environment Variable for the container
  final pulumi.Input<Map<String, EnvironmentVariableResponse>?>?
  environmentVariables,

  /// Describes the Image Specifications
  final pulumi.Input<ImageResponse?>? image,

  /// Describes the jupyter kernel settings for the image if its a custom environment
  final pulumi.Input<JupyterKernelConfigResponse?>? kernel,

  /// Name of the Custom Service
  final pulumi.Input<String?>? name,

  /// Configuring the volumes for the container
  final pulumi.Input<List<VolumeDefinitionResponse>?>? volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'docker':
          ?pulumi.Input.mapOptionalInputValue<
            DockerResponse,
            Map<String, dynamic>
          >(docker, (value) => value.toMap()),
      'endpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointResponse>,
            List<Map<String, dynamic>>
          >(
            endpoints,
            (value) =>
                pulumi.Input.encodeList<EndpointResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'environmentVariables':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, EnvironmentVariableResponse>,
            Map<String, Map<String, dynamic>>
          >(
            environmentVariables,
            (value) =>
                pulumi.Input.encodeMapValues<
                  EnvironmentVariableResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            ImageResponse,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'kernel':
          ?pulumi.Input.mapOptionalInputValue<
            JupyterKernelConfigResponse,
            Map<String, dynamic>
          >(kernel, (value) => value.toMap()),
      'name': ?name,
      'volumes':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumeDefinitionResponse>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<
                  VolumeDefinitionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      docker: pulumi.decodeOptionalObjectInput(
        map['docker'],
        DockerResponse.fromMap,
      ),
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        (value) => pulumi.decodeObjectList(value, EndpointResponse.fromMap),
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) =>
            pulumi.decodeObjectMap(value, EnvironmentVariableResponse.fromMap),
      ),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        ImageResponse.fromMap,
      ),
      kernel: pulumi.decodeOptionalObjectInput(
        map['kernel'],
        JupyterKernelConfigResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      volumes: pulumi.decodeOptionalInput(
        map['volumes'],
        (value) =>
            pulumi.decodeObjectList(value, VolumeDefinitionResponse.fromMap),
      ),
    );
  }
}
