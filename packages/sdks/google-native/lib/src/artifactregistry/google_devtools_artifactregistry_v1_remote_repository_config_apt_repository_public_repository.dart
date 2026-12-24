// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_devtools_artifactregistry_v1_remote_repository_config_apt_repository_public_repository_repository_base.dart';

/// Publicly available Apt repositories constructed from a common repository base and a custom repository path.
class const GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigAptRepositoryPublicRepository({
  /// A common public repository base for Apt.
  final pulumi.Input<
    GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigAptRepositoryPublicRepositoryRepositoryBase?
  >?
  repositoryBase,

  /// A custom field to define a path to a specific repository from the base.
  final pulumi.Input<String?>? repositoryPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'repositoryBase':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigAptRepositoryPublicRepositoryRepositoryBase,
            String
          >(repositoryBase, (value) => value.wireValue),
      'repositoryPath': ?repositoryPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      repositoryBase: pulumi.decodeEnumOptionalInput(
        map['repositoryBase'],
        GoogleDevtoolsArtifactregistryV1RemoteRepositoryConfigAptRepositoryPublicRepositoryRepositoryBase
            .fromValue,
      ),
      repositoryPath: pulumi.decodeOptionalInput(
        map['repositoryPath'],
        pulumi.decodeString,
      ),
    );
  }
}
