// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'docker.dart';
import 'endpoint.dart';
import 'environment_variable.dart';
import 'image.dart';
import 'jupyter_kernel_config.dart';
import 'volume_definition.dart';

/// Specifies the custom service configuration
class const CustomService({
  /// Describes the docker settings for the image
  final pulumi.Input<Docker?>? docker,

  /// Configuring the endpoints for the container
  final pulumi.Input<List<Endpoint>?>? endpoints,

  /// Environment Variable for the container
  final pulumi.Input<Map<String, EnvironmentVariable>?>? environmentVariables,

  /// Describes the Image Specifications
  final pulumi.Input<Image?>? image,

  /// Describes the jupyter kernel settings for the image if its a custom environment
  final pulumi.Input<JupyterKernelConfig?>? kernel,

  /// Name of the Custom Service
  final pulumi.Input<String?>? name,

  /// Configuring the volumes for the container
  final pulumi.Input<List<VolumeDefinition>?>? volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'docker':
          ?pulumi.Input.mapOptionalInputValue<Docker, Map<String, dynamic>>(
            docker,
            (value) => value.toMap(),
          ),
      'endpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<Endpoint>,
            List<Map<String, dynamic>>
          >(
            endpoints,
            (value) => pulumi.Input.encodeList<Endpoint, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'environmentVariables':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, EnvironmentVariable>,
            Map<String, Map<String, dynamic>>
          >(
            environmentVariables,
            (value) =>
                pulumi.Input.encodeMapValues<
                  EnvironmentVariable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image': ?pulumi.Input.mapOptionalInputValue<Image, Map<String, dynamic>>(
        image,
        (value) => value.toMap(),
      ),
      'kernel':
          ?pulumi.Input.mapOptionalInputValue<
            JupyterKernelConfig,
            Map<String, dynamic>
          >(kernel, (value) => value.toMap()),
      'name': ?name,
      'volumes':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumeDefinition>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<VolumeDefinition, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      docker: pulumi.decodeOptionalObjectInput(map['docker'], Docker.fromMap),
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        (value) => pulumi.decodeObjectList(value, Endpoint.fromMap),
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeObjectMap(value, EnvironmentVariable.fromMap),
      ),
      image: pulumi.decodeOptionalObjectInput(map['image'], Image.fromMap),
      kernel: pulumi.decodeOptionalObjectInput(
        map['kernel'],
        JupyterKernelConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      volumes: pulumi.decodeOptionalInput(
        map['volumes'],
        (value) => pulumi.decodeObjectList(value, VolumeDefinition.fromMap),
      ),
    );
  }
}
