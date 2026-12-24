// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_env_var_response.dart';

/// The spec of a Container.
class const GoogleCloudAiplatformV1beta1ContainerSpecResponse({
  /// The arguments to be passed when starting the container.
  required final pulumi.Input<List<String>> args,

  /// The command to be invoked when the container is started. It overrides the entrypoint instruction in Dockerfile when provided.
  required final pulumi.Input<List<String>> command,

  /// Environment variables to be passed to the container. Maximum limit is 100.
  required final pulumi.Input<List<GoogleCloudAiplatformV1beta1EnvVarResponse>>
  env,

  /// The URI of a container image in the Container Registry that is to be run on each worker replica.
  required final pulumi.Input<String> imageUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': args,
      'command': command,
      'env':
          pulumi.Input.mapInputValue<
            List<GoogleCloudAiplatformV1beta1EnvVarResponse>,
            List<Map<String, dynamic>>
          >(
            env,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudAiplatformV1beta1EnvVarResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'imageUri': imageUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      command: pulumi.decodeInput(
        map['command'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      env: pulumi.decodeInput(
        map['env'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1beta1EnvVarResponse.fromMap,
        ),
      ),
      imageUri: pulumi.decodeInput(map['imageUri'], pulumi.decodeString),
    );
  }
}
