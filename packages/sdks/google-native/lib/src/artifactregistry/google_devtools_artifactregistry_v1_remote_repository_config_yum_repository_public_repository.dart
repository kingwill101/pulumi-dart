// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_devtools_artifactregistry_v1_remote_repository_config_yum_repository_public_repository_repository_base.dart';

/// Publicly available Yum repositories constructed from a common repository base and a custom repository path.
class const GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigYumRepositoryPublicRepository({
  /// A common public repository base for Yum.
  final pulumi.Input<
    GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigYumRepositoryPublicRepositoryRepositoryBase?
  >?
  repositoryBase,

  /// A custom field to define a path to a specific repository from the base.
  final pulumi.Input<String?>? repositoryPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'repositoryBase':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigYumRepositoryPublicRepositoryRepositoryBase,
            String
          >(repositoryBase, (value) => value.wireValue),
      'repositoryPath': ?repositoryPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      repositoryBase: pulumi.decodeEnumOptionalInput(
        map['repositoryBase'],
        GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigYumRepositoryPublicRepositoryRepositoryBase
            .fromValue,
      ),
      repositoryPath: pulumi.decodeOptionalInput(
        map['repositoryPath'],
        pulumi.decodeString,
      ),
    );
  }
}
