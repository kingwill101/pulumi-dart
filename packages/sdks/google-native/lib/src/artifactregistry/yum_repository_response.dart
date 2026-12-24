// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_devtools_artifactregistry_v1_remote_repository_config_yum_repository_public_repository_response.dart';

/// Configuration for a Yum remote repository.
class const YumRepositoryResponse({
  /// One of the publicly available Yum repositories supported by Artifact Registry.
  required final pulumi.Input<
    GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigYumRepositoryPublicRepositoryResponse
  >
  publicRepository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicRepository':
          pulumi.Input.mapInputValue<
            GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigYumRepositoryPublicRepositoryResponse,
            Map<String, dynamic>
          >(publicRepository, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicRepository: pulumi.decodeObjectInput(
        map['publicRepository'],
        GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigYumRepositoryPublicRepositoryResponse
            .fromMap,
      ),
    );
  }
}
