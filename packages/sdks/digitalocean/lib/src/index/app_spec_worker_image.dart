// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_spec_worker_image_deploy_on_push.dart';

class const AppSpecWorkerImage({
  /// Configures automatically deploying images pushed to DOCR.
  final pulumi.Input<List<AppSpecWorkerImageDeployOnPush>?>? deployOnPushes,

  /// The image digest. Cannot be specified if `tag` is provided.
  final pulumi.Input<String?>? digest,

  /// The registry name. Must be left empty for the `DOCR` registry type. Required for the `DOCKER_HUB` registry type.
  final pulumi.Input<String?>? registry,

  /// The credentials required to access a private Docker Hub or GitHub registry, in the following syntax `&lt;username&gt;:&lt;token&gt;`.
  final pulumi.Input<String?>? registryCredentials,

  /// The registry type. One of `DOCR` (DigitalOcean container registry) or `DOCKER_HUB`.
  required final pulumi.Input<String> registryType,

  /// The repository name.
  required final pulumi.Input<String> repository,

  /// The repository tag. Defaults to `latest` if not provided.
  final pulumi.Input<String?>? tag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deployOnPushes':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppSpecWorkerImageDeployOnPush>,
            List<Map<String, dynamic>>
          >(
            deployOnPushes,
            (value) =>
                pulumi.Input.encodeList<
                  AppSpecWorkerImageDeployOnPush,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'digest': ?digest,
      'registry': ?registry,
      'registryCredentials': ?registryCredentials,
      'registryType': registryType,
      'repository': repository,
      'tag': ?tag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deployOnPushes: pulumi.decodeOptionalInput(
        map['deployOnPushes'],
        (value) => pulumi.decodeObjectList(
          value,
          AppSpecWorkerImageDeployOnPush.fromMap,
        ),
      ),
      digest: pulumi.decodeOptionalInput(map['digest'], pulumi.decodeString),
      registry: pulumi.decodeOptionalInput(
        map['registry'],
        pulumi.decodeString,
      ),
      registryCredentials: pulumi.decodeOptionalInput(
        map['registryCredentials'],
        pulumi.decodeString,
      ),
      registryType: pulumi.decodeInput(
        map['registryType'],
        pulumi.decodeString,
      ),
      repository: pulumi.decodeInput(map['repository'], pulumi.decodeString),
      tag: pulumi.decodeOptionalInput(map['tag'], pulumi.decodeString),
    );
  }
}
