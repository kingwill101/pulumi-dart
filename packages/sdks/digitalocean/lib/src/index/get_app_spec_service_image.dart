// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_spec_service_image_deploy_on_push.dart';

class const GetAppSpecServiceImage({
  /// Whether to automatically deploy new commits made to the repo.
  required final pulumi.Input<List<GetAppSpecServiceImageDeployOnPush>>
  deployOnPushes,

  /// The image digest. Cannot be specified if `tag` is provided.
  final pulumi.Input<String?>? digest,

  /// The registry name. Must be left empty for the `DOCR` registry type. Required for the `DOCKER_HUB` registry type.
  final pulumi.Input<String?>? registry,

  /// Access credentials for third-party registries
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
          pulumi.Input.mapInputValue<
            List<GetAppSpecServiceImageDeployOnPush>,
            List<Map<String, dynamic>>
          >(
            deployOnPushes,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppSpecServiceImageDeployOnPush,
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
      deployOnPushes: pulumi.decodeInput(
        map['deployOnPushes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAppSpecServiceImageDeployOnPush.fromMap,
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
