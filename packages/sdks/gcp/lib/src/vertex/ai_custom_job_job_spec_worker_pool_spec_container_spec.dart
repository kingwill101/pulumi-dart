// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_custom_job_job_spec_worker_pool_spec_container_spec_env.dart';

class const AiCustomJobJobSpecWorkerPoolSpecContainerSpec({
  /// The arguments to be passed when starting the container.
  final pulumi.Input<List<String>?>? args,

  /// The command to be invoked when the container is started. It overrides the entrypoint instruction in Dockerfile when provided.
  final pulumi.Input<List<String>?>? commands,

  /// Environment variables to be passed to the container. Maximum limit is 100.
  /// Structure is documented below.
  final pulumi.Input<List<AiCustomJobJobSpecWorkerPoolSpecContainerSpecEnv>?>?
  envs,

  /// The URI of a container image in the Container Registry that is to be run on each worker replica.
  required final pulumi.Input<String> imageUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': ?args,
      'commands': ?commands,
      'envs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiCustomJobJobSpecWorkerPoolSpecContainerSpecEnv>,
            List<Map<String, dynamic>>
          >(
            envs,
            (value) =>
                pulumi.Input.encodeList<
                  AiCustomJobJobSpecWorkerPoolSpecContainerSpecEnv,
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
      commands: pulumi.decodeOptionalInput(
        map['commands'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      envs: pulumi.decodeOptionalInput(
        map['envs'],
        (value) => pulumi.decodeObjectList(
          value,
          AiCustomJobJobSpecWorkerPoolSpecContainerSpecEnv.fromMap,
        ),
      ),
      imageUri: pulumi.decodeInput(map['imageUri'], pulumi.decodeString),
    );
  }
}
