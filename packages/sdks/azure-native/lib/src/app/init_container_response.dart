// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_resources_response.dart';
import 'environment_var_response.dart';
import 'volume_mount_response.dart';

/// Container App init container definition
class const InitContainerResponse({
  /// Container start command arguments.
  final pulumi.Input<List<String>?>? args,

  /// Container start command.
  final pulumi.Input<List<String>?>? command,

  /// Container environment variables.
  final pulumi.Input<List<EnvironmentVarResponse>?>? env,

  /// Container image tag.
  final pulumi.Input<String?>? image,

  /// The type of the image. Set to CloudBuild to let the system manages the image, where user will not be able to update image through image field. Set to ContainerImage for user provided image.
  final pulumi.Input<String?>? imageType,

  /// Custom container name.
  final pulumi.Input<String?>? name,

  /// Container resource requirements.
  final pulumi.Input<ContainerResourcesResponse?>? resources,

  /// Container volume mounts.
  final pulumi.Input<List<VolumeMountResponse>?>? volumeMounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': ?args,
      'command': ?command,
      'env':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentVarResponse>,
            List<Map<String, dynamic>>
          >(
            env,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentVarResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image': ?image,
      'imageType': ?imageType,
      'name': ?name,
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerResourcesResponse,
            Map<String, dynamic>
          >(resources, (value) => value.toMap()),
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
      args: pulumi.decodeOptionalInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      command: pulumi.decodeOptionalInput(
        map['command'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      env: pulumi.decodeOptionalInput(
        map['env'],
        (value) =>
            pulumi.decodeObjectList(value, EnvironmentVarResponse.fromMap),
      ),
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      imageType: pulumi.decodeOptionalInput(
        map['imageType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resources: pulumi.decodeOptionalObjectInput(
        map['resources'],
        ContainerResourcesResponse.fromMap,
      ),
      volumeMounts: pulumi.decodeOptionalInput(
        map['volumeMounts'],
        (value) => pulumi.decodeObjectList(value, VolumeMountResponse.fromMap),
      ),
    );
  }
}
