// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_env_var.dart';

/// The spec of a Container.
class const GoogleCloudAiplatformV1beta1ContainerSpec({
  /// The arguments to be passed when starting the container.
  final pulumi.Input<List<String>?>? args,

  /// The command to be invoked when the container is started. It overrides the entrypoint instruction in Dockerfile when provided.
  final pulumi.Input<List<String>?>? command,

  /// Environment variables to be passed to the container. Maximum limit is 100.
  final pulumi.Input<List<GoogleCloudAiplatformV1beta1EnvVar>?>? env,

  /// The URI of a container image in the Container Registry that is to be run on each worker replica.
  required final pulumi.Input<String> imageUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': ?args,
      'command': ?command,
      'env':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudAiplatformV1beta1EnvVar>,
            List<Map<String, dynamic>>
          >(
            env,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudAiplatformV1beta1EnvVar,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'imageUri': imageUri,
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
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1beta1EnvVar.fromMap,
        ),
      ),
      imageUri: pulumi.decodeInput(map['imageUri'], pulumi.decodeString),
    );
  }
}
