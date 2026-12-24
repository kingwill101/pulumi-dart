// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_devtools_artifactregistry_v1_remote_repository_config_apt_repository_public_repository.dart';

/// Configuration for an Apt remote repository.
class const AptRepository({
  /// One of the publicly available Apt repositories supported by Artifact Registry.
  final pulumi.Input<
    GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigAptRepositoryPublicRepository?
  >?
  publicRepository,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'publicRepository':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigAptRepositoryPublicRepository,
            Map<String, dynamic>
          >(publicRepository, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicRepository: pulumi.decodeOptionalObjectInput(
        map['publicRepository'],
        GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigAptRepositoryPublicRepository
            .fromMap,
      ),
    );
  }
}
