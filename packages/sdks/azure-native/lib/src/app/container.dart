// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_app_probe.dart';
import 'container_resources.dart';
import 'environment_var.dart';
import 'volume_mount.dart';

/// Container App container definition
class const Container({
  /// Container start command arguments.
  final pulumi.Input<List<String>?>? args,

  /// Container start command.
  final pulumi.Input<List<String>?>? command,

  /// Container environment variables.
  final pulumi.Input<List<EnvironmentVar>?>? env,

  /// Container image tag.
  final pulumi.Input<String?>? image,

  /// The type of the image. Set to CloudBuild to let the system manages the image, where user will not be able to update image through image field. Set to ContainerImage for user provided image.
  final pulumi.Input<dynamic>? imageType,

  /// Custom container name.
  final pulumi.Input<String?>? name,

  /// List of probes for the container.
  final pulumi.Input<List<ContainerAppProbe>?>? probes,

  /// Container resource requirements.
  final pulumi.Input<ContainerResources?>? resources,

  /// Container volume mounts.
  final pulumi.Input<List<VolumeMount>?>? volumeMounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': ?args,
      'command': ?command,
      'env':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentVar>,
            List<Map<String, dynamic>>
          >(
            env,
            (value) =>
                pulumi.Input.encodeList<EnvironmentVar, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'image': ?image,
      'imageType': ?imageType,
      'name': ?name,
      'probes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ContainerAppProbe>,
            List<Map<String, dynamic>>
          >(
            probes,
            (value) =>
                pulumi.Input.encodeList<
                  ContainerAppProbe,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerResources,
            Map<String, dynamic>
          >(resources, (value) => value.toMap()),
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
        (value) => pulumi.decodeObjectList(value, EnvironmentVar.fromMap),
      ),
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      imageType: pulumi.decodeOptionalInput(map['imageType'], (value) => value),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      probes: pulumi.decodeOptionalInput(
        map['probes'],
        (value) => pulumi.decodeObjectList(value, ContainerAppProbe.fromMap),
      ),
      resources: pulumi.decodeOptionalObjectInput(
        map['resources'],
        ContainerResources.fromMap,
      ),
      volumeMounts: pulumi.decodeOptionalInput(
        map['volumeMounts'],
        (value) => pulumi.decodeObjectList(value, VolumeMount.fromMap),
      ),
    );
  }
}
